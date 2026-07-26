From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellium-desktop: init at 0-unstable-2026-07-23
Date: Sun, 26 Jul 2026 22:51:00 +0000
Message-ID: <546102.rc3653618924@nixpkgs.nixlore.dev>
In-Reply-To: <546102.patch.f363f38c1fca@nixpkgs.nixlore.dev>
References: <546102@nixpkgs.nixlore.dev> <546102.patch.f363f38c1fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546102#discussion_r3653618924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellium-desktop/package.nix b/pkgs/by-name/je/jellium-desktop/package.nix
> @@ -0,0 +1,208 @@
> [...]
> +  cef = callPackage ./cef.nix { };
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "jellium-desktop";
> +  version = "unstable-2026-07-23";
> +
> +  CEF_PATH = "${cef}";
> +  LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";

```suggestion
  env = {
    CEF_PATH = "${cef}";
    LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
  };
```
