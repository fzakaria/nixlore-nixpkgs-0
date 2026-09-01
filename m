From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Tue, 01 Sep 2026 10:58:22 +0000
Message-ID: <553326.rc3903404820@nixpkgs.nixlore.dev>
In-Reply-To: <553326.rc3792242840@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.rc3792242840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3903404820
X-GitHub-Login: theCapypara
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

:information_source: With direct interpolation this fails with:
```
error: files created by builtins.toFile may not reference derivations, but shared-libs-hook.sh references !out!dik5mkzq76vv5ian6lj4j7qx5m4wnxbd-patchelf-0.15.2.drv
```
(with `substitutions` it works)
