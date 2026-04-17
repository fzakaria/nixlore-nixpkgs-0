From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: fix build with boost 1.89
Date: Fri, 17 Apr 2026 19:08:25 +0000
Message-ID: <510846.rc3102666751@nixpkgs.nixlore.dev>
In-Reply-To: <510846.patch.35047196974f@nixpkgs.nixlore.dev>
References: <510846@nixpkgs.nixlore.dev> <510846.patch.35047196974f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510846#discussion_r3102666751
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/electricsheep/package.nix b/pkgs/by-name/el/electricsheep/package.nix
> @@ -34,6 +35,11 @@ stdenv.mkDerivation {
>    patches = [
>      # <https://github.com/scottdraves/electricsheep/pull/126>
>      ./boost-1.85.patch
> +    (fetchpatch {
> +      url = "https://gitweb.gentoo.org/repo/proj/guru.git/plain/app-misc/electricsheep/files/electricsheep-boost-system-r1.patch?id=b9f2c3c92d29ed57491a88e45dc8a99bbc73fc15";
> +      hash = "sha256-wCRT0pSC9w+XXAbeCTukvPMu5mVeGdfwnkBieMmBIwA=";
> +      extraPrefix = "";

Is there a reason to pass `extraPrefix = ""`? I was able to build just fine without this argument.
