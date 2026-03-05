From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: fix xdg-open
Date: Thu, 05 Mar 2026 03:27:00 +0000
Message-ID: <496711.rc2887368030@nixpkgs.nixlore.dev>
In-Reply-To: <496711.rc2887301216@nixpkgs.nixlore.dev>
References: <496711@nixpkgs.nixlore.dev> <496711.rc2887301216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496711#discussion_r2887368030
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

appears not, hm. does that mean that only the openssl bit is necessary then? or am i not following? I (possibly mistakenly) assumed xdg-utils was in that spot for a distinct reason based on the prev PR.

> Also, to make xdg-open work we need to ensure the right version of
openssl is available since it's loaded as a transitive dependency.

This is the note about openssl in the original commit
