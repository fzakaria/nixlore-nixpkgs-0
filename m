From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chronicler: init at 0.47.0
Date: Sun, 01 Mar 2026 22:01:27 +0000
Message-ID: <495618.rc2869872722@nixpkgs.nixlore.dev>
In-Reply-To: <495618.patch.b088f496315d@nixpkgs.nixlore.dev>
References: <495618@nixpkgs.nixlore.dev> <495618.patch.b088f496315d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495618#discussion_r2869872722
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -322,7 +322,9 @@ with pkgs;
>    chef-cli = callPackage ../tools/misc/chef-cli { };
>  
>    coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
> -
> +  
> +  chronicler = callPackage ../applications/editors/chronicler { };
> +

Please move your package into `pkgs/by-name/ch/chronicler/package.nix`. This will make the package auto resolved and no longer requiring an entry within `all-packages.nix`. This is now the preferred way to add new packages!
