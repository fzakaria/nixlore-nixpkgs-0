From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alvr: use ffmpeg_6 with patches from alvr source
Date: Fri, 10 Apr 2026 21:34:19 +0000
Message-ID: <508407.rc3066848765@nixpkgs.nixlore.dev>
In-Reply-To: <508407.rc3060415906@nixpkgs.nixlore.dev>
References: <508407@nixpkgs.nixlore.dev> <508407.rc3060415906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508407#discussion_r3066848765
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
> @@ -40,8 +40,12 @@
>    x264,
>    xvidcore,
>  }:
> +let
> +  ffmpeg_patched = callPackage ./ffmpeg.nix { };

I renamed it, and added it as a passthru as I've seen on e.g. stalwart-mail. Seems to make it easier to override more easily :) (seen [here](https://github.com/NixOS/nixpkgs/blob/4e92bbcdb030f3b4782be4751dc08e6b6cb6ccf2/pkgs/by-name/st/stalwart-mail/package.nix#L179)).
