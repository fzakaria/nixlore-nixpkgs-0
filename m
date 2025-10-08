From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Wed, 08 Oct 2025 08:35:08 +0000
Message-ID: <444603.rc2413053178@nixpkgs.nixlore.dev>
In-Reply-To: <444603.rc2365635969@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.rc2365635969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2413053178
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
> @@ -1,144 +1,24 @@
> [...]
> +    linphone-sdk-hash = "sha256-lv2phU2qF51OIejzjgaBUo9NIdDv4bbK+bpY37Gnr8U=";
>    };
> +  f =
> +    self:
> +    let
> +      packages = lib.filterAttrs (name: value: value == "directory") (builtins.readDir ./.);
> +    in
> +    libsForQt5 // (lib.mapAttrs (name: value: self.callPackage ./${name} { }) packages);

Ok, makes sense. I decided to just get rid of the scope merge and use `libsForQt5` in the packages directly. Should also make it more straightforward to upgrade to qt6 later (since afaict, there will be mixed qt6 / qt5 for a bit).
