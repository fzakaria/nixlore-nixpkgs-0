From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Sat, 29 Aug 2026 17:46:26 +0000
Message-ID: <547702.rc3887248388@nixpkgs.nixlore.dev>
In-Reply-To: <547702.patch.7772bcff2610@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.patch.7772bcff2610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3887248388
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -27,9 +27,6 @@ let
>    finalPackage = cfg.package.override {
>      inherit (cfg) providers;
>    };
> -
> -  # YouTube Music needs deno with JIT to solve yt-dlp challenges
> -  useYTMusic = lib.elem "ytmusic" cfg.providers;

The `useYTMusic` comment applies to both `deno` and `"@pkey"`. I don't see how removing `useYTMusic` would improve things. Please argue for your change or revert this hunk.
