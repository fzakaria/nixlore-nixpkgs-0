From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add `packages` option
Date: Thu, 23 Jul 2026 18:35:28 +0000
Message-ID: <481862.rc3640493749@nixpkgs.nixlore.dev>
In-Reply-To: <481862.patch.0cba9669ef94@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev> <481862.patch.0cba9669ef94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862#discussion_r3640493749
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/timekpr.nix b/nixos/modules/services/security/timekpr.nix
> @@ -35,8 +35,7 @@ in
>        members = cfg.adminUsers;
>      };
>  
> -    environment.systemPackages = [
> -      # Add timekpr to system packages so that polkit can find it
> +    security.polkit.packages = [

We should keep `environment.systemPackages` for the timekpr CLIs to be available
