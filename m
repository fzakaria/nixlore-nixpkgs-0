From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch-bare: Fix deadlock in flush_wayland_fd()
Date: Sun, 31 Aug 2025 12:27:02 +0000
Message-ID: <438064.rc2312438856@nixpkgs.nixlore.dev>
In-Reply-To: <438064.patch.84ab0609ace7@nixpkgs.nixlore.dev>
References: <438064@nixpkgs.nixlore.dev> <438064.patch.84ab0609ace7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438064#discussion_r2312438856
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
> @@ -67,6 +68,13 @@ stdenv.mkDerivation rec {
>      rev = "v${version}";
>    };
>  
> +  extraPatches = [

Did you make sure that the patch was applied? I know that some derivations have `extraPatches`, but they're generally custom builders, not `mkDerivation`, that generally expects `patches`.
