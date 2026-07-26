From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sun, 26 Jul 2026 20:31:16 +0000
Message-ID: <508608.rc3653369863@nixpkgs.nixlore.dev>
In-Reply-To: <508608.r4782536512@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.r4782536512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3653369863
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -58,6 +58,14 @@ let
>        "*" # password unset
>      ]);
>  
> +  # userborn cannot allocate subid ranges at runtime on an immutable /etc,

Why not? Userborn would just allocate them at `passwordFilesLocation` and then symlink or bind mount the files to /etc.
