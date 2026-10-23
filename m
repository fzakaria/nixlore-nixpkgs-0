From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athas: 0.7.2 -> 0.17.0
Date: Fri, 23 Oct 2026 12:04:39 +0000
Message-ID: <577692.rc4359313117@nixpkgs.nixlore.dev>
In-Reply-To: <577692.patch.e618572d3f28@nixpkgs.nixlore.dev>
References: <577692@nixpkgs.nixlore.dev> <577692.patch.e618572d3f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577692#discussion_r4359313117
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/athas/package.nix b/pkgs/by-name/at/athas/package.nix

**Line 77 — `outputHash`:**

Bun installs architecture-specific dependencies, but this output uses the same hash for x86_64 and aarch64. The x86_64 output contains x64 native bindings, while aarch64 resolves to the same store path.

Could you make the dependency output platform-independent or use per-architecture hashes, then verify an aarch64 build?


**Line 91 — `.plugins.updater`:**

Could you install upstream's `managed-by-package-manager` marker next to the executable?

Athas recognizes that marker and disables its update flow. Clearing the endpoints alone leaves update checks failing, since the Tauri hook builds a deb bundle that Athas considers self-updatable.

For example:

```nix
    postInstall = ''
      touch "$out/bin/managed-by-package-manager"
    '';
```

Please keep `createUpdaterArtifacts = false` as well.

**Line 148 — `platforms`:**


Could we retain the original platform list?

```nix
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
```

`lib.platforms.linux` includes architectures unsupported by Bun; evaluation on i686-linux fails because of that dependency.

**Optional, line 35 — `doCheck`:**

Could you add a comment explaining why tests are disabled?

**Optional, line 39 — `tauriBuildFlags`:**

Could you document which version mismatch requires `--ignore-version-mismatches`?
