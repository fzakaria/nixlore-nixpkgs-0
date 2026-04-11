From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logind: only enable if systemd-logind was built
Date: Sat, 11 Apr 2026 17:17:23 +0000
Message-ID: <508968.rc3068325685@nixpkgs.nixlore.dev>
In-Reply-To: <508968.patch.913747b843a4@nixpkgs.nixlore.dev>
References: <508968@nixpkgs.nixlore.dev> <508968.patch.913747b843a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508968#discussion_r3068325685
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
> @@ -40,7 +40,7 @@
>      };
>    };
>  
> -  config = {
> +  config = lib.mkIf (config.systemd.package.withLogind) {

I would prefer if you added an enable option that is set to false if withLogind is false.
