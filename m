From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Fri, 20 Feb 2026 21:30:19 +0000
Message-ID: <455683.rc2835173389@nixpkgs.nixlore.dev>
In-Reply-To: <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2835173389
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/libs.nix b/pkgs/by-name/cu/cubyz/libs.nix
> @@ -0,0 +1,69 @@
> [...]
> +  llvmPackages,
> +  #  pkg-config,
> +}:
> +let
> +  zig_hook =
> +    (
> +      (zig.override {
> +        llvmPackages = llvmPackages;

Shouldn't we pin this to specific llvm version to avoid breakage once the default changes?
```suggestion
        llvmPackages = llvmPackages_21;
```
