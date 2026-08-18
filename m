From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 18 Aug 2026 09:20:37 +0000
Message-ID: <552984.rc3802737415@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3801744815@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3801744815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3802737415
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,171 @@
> [...]
> +        MemoryDenyWriteExecute = false;
> +      };
> +    };
> +
> +    users.users = lib.mkIf (cfg.user == "aurral") {
> +      aurral = {
> +        group = cfg.group;
> +        uid = config.ids.uids.aurral;

Indeed, that's bad... I'm setting the user/group on my server.

 It interacts with shared files, so I don't think `DynamicUser` would be appropriate.  Is dynamic persistent ids on activation still okay ?
