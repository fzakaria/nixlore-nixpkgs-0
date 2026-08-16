From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Sun, 16 Aug 2026 16:39:09 +0000
Message-ID: <553326.rc3792242840@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3792242840
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
> @@ -0,0 +1,34 @@
> [...]
> +  stdenv,
> +  makeSetupHook,
> +  patchelf,
> +}:
> +makeSetupHook
> +  {
> +    name = "shared-libs-hook";
> +    propagatedBuildInputs = [ patchelf ];

Quoting [the manual](https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs.makeSetupHook):

> Put dependencies [in `propagatedBuildInputs`] if they have hooks or necessary dependencies propagated otherwise prefer direct paths to executables.

In this case, I think we can use a direct path to `${lib.getExe patchelf}` without adding a propagatedBuildInput. Either direct interpolation, or using the [`substitutions`](https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs.makeSetupHook) system.
