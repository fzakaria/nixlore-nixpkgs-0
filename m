From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Tue, 14 Jul 2026 16:00:51 +0000
Message-ID: <490985.c4971281034@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4971281034
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave the refactoring to `attrTag` a shot with Claude Code (with **many** revisions until I was happy with the end-result). Claude Code also helped me to create a mermaid diagram to visualize how the final configuration is composed. Actually the rendering works better at [markdownviewer.pages.dev/#share=eJy...](https://markdownviewer.pages.dev/#share=eJytVEuOGjEQ3c8pSl5BAs18dqNkEkWjLLJgRoGsWlHadBeNoduNbDcfAdKscoAcIYscjJOk7P7wVyIlQrKgXPXqvapngiBIUaVcRFfDJJuHI64M9B-vAFDyQYINn2lUMxGi9oziOBQTr7iBt2BUjuxrs06GdvsBhNTmMDJV2eyKQjofxIpPR9DzWc9wI0IIMzkUMcD2-w-AiGOaSSopokOREDrV0Y1QGBpBl_0PLmCbrJg9eZJAgxuj-jxusk19azuvLcQa9NBn-6DEvKz03M_GDNWA6KTNNwPVeVBZboSMvVfAZQRJFvLkOcljIZ95OOExakhzwh8gYDo1S-quaUQGo2bJtm6v0VgkTRRilD6jAxU3CJ96T10YqiytiVSpJYTNL6c59hmJz5UWM_wyjai8ZaM0j3tHd_vy001YRKh0IQgaDrsU0iKqtNpmnY2LKSqRoqTO3p4-XRWe0bzTNna8NGGfTLXSF4F26_XGOpOuEGV04IDPPntcSp6SBUqWpQeOlAyIyuSSCSKkxdLB88RQ92pv1SjL9bxzumVOPrmHFZRUV7ChD-mln96UmxHFOmjCTmnyToW2TJNKu-W2YtVFxRQaFvtJwZEJiRi0PXLBfES7zCXRWhdPocJyHrHFa1DXPpPZkfoDN9aq_mC-Gpg5pSurrQVV9YZRrxufHTZyB23DDsbmu8av6yJozLkJCWX78qt5npTd3W77rnMi5IS-v3eIJ-RwYVBJnny8RPL2_5P868kVTsvU8phZi94OGcSSLljenbDc1f7LLL9Jsch0u4pZF7rkXXuvu5_o4u2uzdt_b-q6sGDxf4HR2r5fG7-5EL-9EL87Fw-C4DfVgyhd) than inline.
```mermaid
flowchart TD
  enable(["services.traefik.enable = true"])
  enable --> inst
  enable --> prov

  subgraph S["Static config  →  daemon --configfile"]
    direction TB
    inst{"install (attrTag)"}
    inst -->|file| sf["--configfile = install.file (verbatim)<br/>routing.* and localPluginPackages must be empty (asserted)"]
    inst -->|settings| sgen["generate JSON from install.settings"]
    sgen --> inj["recursiveUpdate, inject:<br/>• providers.file  (from routing, below)<br/>• experimental.localPlugins  (from localPluginPackages)"]
    inj --> sout["--configfile = generated static.json"]
  end

  subgraph R["Dynamic routing  →  providers.file block"]
    direction TB
    def["default = routing.settings empty ?<br/>null : { file = { } }  (file.path = /etc/traefik/routing.yml)"]
    prov{"routing.provider (nullOr attrTag)"}
    def -.->|when unset| prov
    prov -->|null| r0["no providers.file<br/>routing.settings must be empty (asserted)"]
    prov -->|"file {path, settings}"| r1["providers.file.filename = path<br/>+ settings (watch, …)<br/>routing.settings → generated file linked @ path"]
    prov -->|"externalFile {path, settings}"| r2["providers.file.filename = path<br/>+ settings (watch, …)<br/>routing.settings must be empty (asserted)"]
    prov -->|"directory {path, settings, extraFiles}"| r3["providers.file.directory = path<br/>+ settings (watch, …)<br/>routing.settings → _nixos-settings.yml<br/>extraFiles.N → _nixos-extra-N.yml"]
  end

  r0 -.->|injected| inj
  r1 -.->|injected| inj
  r2 -.->|injected| inj
  r3 -.->|injected| inj
```
The two genuine startup-time exclusivities become two `lib.types.attrTag`s, so illegal combinations are *unrepresentable by construction* instead of caught by the `opt.*.highestPrio` assertions:

- `install = attrTag { file; settings; }`
- `routing.provider = nullOr (attrTag { file; externalFile; directory; })`

A few notes:

- **Downstream stays composable:** `routing.settings` (the dynamic content) lives *outside* the provider tag, so other modules (e.g. pangolin) can add routers/services without knowing the provider mode. Per-file layout is `routing.provider.directory.extraFiles`.
- **Each provider mode is `{ path; settings; }`:** `path` maps to `providers.file.filename`/`directory`; `settings` is a freeform passthrough for any other `providers.file.*` key (e.g. `watch`). The file provider is therefore configured entirely through `routing.provider`, never in `install.settings`.
- **Back-compat:** the renames are kept; `dynamicConfigFile` retargets to `routing.provider.externalFile.path`. Combinations previously resolved silently by precedence now error.
- **Testing:** I ported `nixos/tests/traefik.nix` to the new options and ran it in VMs — the routing subtests pass, i.e. Traefik actually serves the routes the refactor produces (a single generated file; and a directory holding two separate `extraFiles` plus `routing.settings`). One subtest fails: the Docker-label provider (`nginx.docker`, 404). That node uses `providers.docker`, not the file provider this PR touches, and the config NixOS generates for it is unchanged by this branch (identical `/nix/store` path before/after). I couldn't use the sandboxed test runner locally (permissions), so I booted the VMs directly, where nested Docker networking is flaky — so this is almost certainly a local-environment artifact rather than a regression; worth a re-run on CI.

The change is two commits on [`traefik-install-routing-attrtag`](https://github.com/RafaelKr/nixpkgs/tree/traefik-install-routing-attrtag) in my fork — [**diff against this PR**](https://github.com/RafaelKr/nixpkgs/compare/d46ba0e4acb8901b5bb8b738d8b5263c9da97c28...traefik-install-routing-attrtag). Feel free to cherry-pick and evolve on top. Happy to iterate on it or drop it if you'd rather not take this direction.
