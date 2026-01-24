From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Sat, 24 Jan 2026 18:05:01 +0000
Message-ID: <476301.rc2724452101@nixpkgs.nixlore.dev>
In-Reply-To: <476301.rc2658074252@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev> <476301.rc2658074252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#discussion_r2724452101
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -91,7 +91,18 @@ lib.init bootStages
>        inherit config;
>        overlays = overlays ++ crossOverlays;
>        selfBuild = false;
> -      inherit stdenvNoCC;
> +      # we don't want this in stdenv
> +      stdenvNoCC = stdenvNoCC.override (old: {

Sorry I phrased it wrong, I was trying to understand how often is it that a `stdenvNoCC` / `runCommand` needs this script? I don't have a good intuition for that, though I realized that you concluded that it was "often enough" that this change was was warranted.
