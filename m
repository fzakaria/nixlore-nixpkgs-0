From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: move to pkgs/by-name
Date: Sun, 23 Nov 2025 19:10:40 +0000
Message-ID: <464307.rc2554266884@nixpkgs.nixlore.dev>
In-Reply-To: <464307.rc2554205129@nixpkgs.nixlore.dev>
References: <464307@nixpkgs.nixlore.dev> <464307.rc2554205129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464307#discussion_r2554266884
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10722,7 +10723,7 @@ with pkgs;
>  
>    clipgrab = libsForQt5.callPackage ../applications/video/clipgrab { };
>  
> -  cmus = callPackage ../applications/audio/cmus {
> +  cmus = callPackage ../by-name/cm/cmus/package.nix {

The only other package that uses an override for version 7 in all-packages is audacity, otoh 27 packages directly use `ffmpeg_7` in their package expression.
Obviously this is somewhat subjective, but I think it's more valuable to make code easily readable, and from that perspective keeping everything localized in the `package.nix` is better.
