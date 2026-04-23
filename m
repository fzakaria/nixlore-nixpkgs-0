From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Windsurf-Next as a package
Date: Thu, 23 Apr 2026 15:38:01 +0000
Message-ID: <512815.rc3131987995@nixpkgs.nixlore.dev>
In-Reply-To: <512815.patch.cc116adc1c35@nixpkgs.nixlore.dev>
References: <512815@nixpkgs.nixlore.dev> <512815.patch.cc116adc1c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512815#discussion_r3131987995
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windsurf-next/package.nix b/pkgs/by-name/wi/windsurf-next/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  iconName = "windsurf-next";
> +
> +  sourceRoot = if stdenv.hostPlatform.isDarwin then "Windsurf - Next.app" else "Windsurf";
> +  sourceExecutableName = if stdenv.hostPlatform.isDarwin then "Windsurf - Next" else "windsurf-next";
> +
> +  src = fetchurl { inherit (info) url sha256; };
> +
> +  tests = nixosTests.vscodium;

`buildVscode` exposes the provided `tests` via `passthru.tests` and (in most call sites) expects an attribute set of tests. Here `tests` is set to a single derivation (`nixosTests.vscodium`), which is inconsistent with the common pattern (e.g. `pkgs/applications/editors/vscode/vscode.nix` uses `tests = { inherit (nixosTests) vscode-remote-ssh; };`). Consider changing this to an attrset (e.g. `{ inherit (nixosTests) vscodium; }`) so downstream tooling can discover/compose tests consistently.
```suggestion
  tests = { inherit (nixosTests) vscodium; };
```
