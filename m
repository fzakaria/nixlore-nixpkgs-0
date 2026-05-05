From: "liferooter" <liferooter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Tue, 05 May 2026 10:13:48 +0000
Message-ID: <516017.rc3187644027@nixpkgs.nixlore.dev>
In-Reply-To: <516017.rc3186686129@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev> <516017.rc3186686129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#discussion_r3187644027
X-GitHub-Login: liferooter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
> @@ -179,7 +175,7 @@ stdenvUsed.mkDerivation (finalAttrs: {
> 
>      mkdir -p $out/bin
>      cat <<EOF >$out/bin/nethack

https://gitlab.com/liferooter/the-config/-/blob/2d3087a1bf3cc723260389ca9836ca318cc37537/packages/nethack/default.nix

Here are my own experiments with packaging NetHack 5.0. It's based on this PR and my previous NetHack 3.7 package. It uses `VAR_PLAYGROUND` and `VARDIR`, which greatly simplifies the script. It also simplifies and improves some other things, like:
- Generally simplifies things across package definition
- Allows enabling both X11 and Qt support
- Enables wizard mode for all users, which I believe suits better for a Nix package
- Adds me to package maintainers :)

It works for me with curses/Qt/X11 variants on Linux. Unfortunately, I don't have a machine with macOS, so the macOS build is probably broken. It would be nice to join efforts and incorporate my improvements into this PR, but I need help fixing macOS-specific problems that I cannot resolve on my own.
