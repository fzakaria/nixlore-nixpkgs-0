From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: livebook
Date: Tue, 22 Jul 2025 05:15:04 +0000
Message-ID: <427329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427329
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```console
$ nix-shell -p livebook
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302340290

### Relevant log output

```console
building '/nix/store/ylx5lw6bapw91m211pzryrn5i2pcf57q-livebook-0.16.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/acqd8d8hhqkrcgvg9gwihpv805hspjky-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
==> earmark_parser
Compiling 2 files (.xrl)
Compiling 1 file (.yrl)
Compiling 3 files (.erl)
Compiling 47 files (.ex)
Generated earmark_parser app
==> pluggable
Compiling 4 files (.ex)
Generated pluggable app
==> decimal
Compiling 4 files (.ex)
Generated decimal app
==> mime
Compiling 1 file (.ex)
Generated mime app
==> livebook
escript: Not an archive file
** (Mix) Could not compile dependency :iso8601, "/nix/store/vs0dnnlcsx5rm57r1ymn13s1748vsbdh-rebar3-3.25.0/bin/rebar3 bare compile --paths /build/source/_build/prod/lib/*/ebin" command failed. Errors may have been logged above. You can recompile this dependency with "mix deps.compile iso8601 --force", update it with "mix deps.update iso8601" or clean it with "mix deps.clean iso8601"
error: builder for '/nix/store/ylx5lw6bapw91m211pzryrn5i2pcf57q-livebook-0.16.4.drv' failed with exit code 1;
       last 24 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/acqd8d8hhqkrcgvg9gwihpv805hspjky-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > ==> earmark_parser
       > Compiling 2 files (.xrl)
       > Compiling 1 file (.yrl)
       > Compiling 3 files (.erl)
       > Compiling 47 files (.ex)
       > Generated earmark_parser app
       > ==> pluggable
       > Compiling 4 files (.ex)
       > Generated pluggable app
       > ==> decimal
       > Compiling 4 files (.ex)
       > Generated decimal app
       > ==> mime
       > Compiling 1 file (.ex)
       > Generated mime app
       > ==> livebook
       > escript: Not an archive file
       > ** (Mix) Could not compile dependency :iso8601, "/nix/store/vs0dnnlcsx5rm57r1ymn13s1748vsbdh-rebar3-3.25.0/bin/rebar3 bare compile --paths /build/source/_build/prod/lib/*/ebin" command failed. Errors may have been logged above. You can recompile this dependency with "mix deps.compile iso8601 --force", update it with "mix deps.update iso8601" or clean it with "mix deps.clean iso8601"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250624.30a61f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2-pre20250629-f3a7bbe
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/aidan/.config/nix/nix.conf:/home/aidan/.config/kdedefaults/nix/nix.conf:/nix/store/wa2j4cd5v5sm1xn8brn0a6dn9d4wb24b-plasma-workspace-6.4.1/etc/xdg/nix/nix.conf:/nix/store/rxx063c9d1y5pssrriqg0gs67gjw8wzg-kglobalacceld-6.4.1/etc/xdg/nix/nix.conf:/nix/store/6097lrn64s3hnwrgimagi91fdni582g7-baloo-6.15.0/etc/xdg/nix/nix.conf:/home/aidan/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/aidan/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/aidan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/aidan/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/f1d6jlz3762ai33rf98xz6d04hgavv81-lix-2.93.2-pre20250629-f3a7bbe/share`
 - channels(root): `""`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`



### Notify maintainers

@Munksgaard @scvalex

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427329
