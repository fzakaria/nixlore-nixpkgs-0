From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: fix xdg-open
Date: Thu, 05 Mar 2026 06:25:51 +0000
Message-ID: <496711.rc2887908810@nixpkgs.nixlore.dev>
In-Reply-To: <496711.rc2887301216@nixpkgs.nixlore.dev>
References: <496711@nixpkgs.nixlore.dev> <496711.rc2887301216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496711#discussion_r2887908810
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -78,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
>    runtimeDependencies =
>      lib.optionals stdenv.hostPlatform.isLinux [
>        gtk3 # libSwell needs libgdk-3.so.0
> +      xdg-utils # Required for desktop integration

It seems to work! I unset PATH when running it, and now the error is not about xdg-open itself, but erroring if xdg-open can't find a sensible program to open a given thing with (which seems reasonable given unsetting PATH would make my file explorer impossible to find, for example)

Thank you for being patient with me :heart:
