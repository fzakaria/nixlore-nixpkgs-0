From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alvr: use ffmpeg_6 with patches from alvr source
Date: Thu, 09 Apr 2026 20:16:11 +0000
Message-ID: <508407.rc3060415906@nixpkgs.nixlore.dev>
In-Reply-To: <508407.patch.591867b0105a@nixpkgs.nixlore.dev>
References: <508407@nixpkgs.nixlore.dev> <508407.patch.591867b0105a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508407#discussion_r3060415906
X-GitHub-Login: Atemu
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

I'd prefer this to be a `ffmpeg-alvr` input with the callPackage as its default so that it's easily overrideable.
