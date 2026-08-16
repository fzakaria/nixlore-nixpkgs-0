From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Sun, 16 Aug 2026 16:04:19 +0000
Message-ID: <551819.rc3792175768@nixpkgs.nixlore.dev>
In-Reply-To: <551819.rc3784361588@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.rc3784361588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3792175768
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
> @@ -76,16 +84,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  mesonFlags = [
> -    "-Dgtk_doc=${if (stdenv.buildPlatform == stdenv.hostPlatform) then "enabled" else "disabled"}"
> -    "-Dintrospection=${if (stdenv.buildPlatform == stdenv.hostPlatform) then "enabled" else "disabled"}"
> -    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
> -  ];
> +  mesonFlags = lib.mapAttrsToList lib.mesonEnable {
> +    gtk_doc = enableDocumentation;
> +    introspection = (stdenv.buildPlatform == stdenv.hostPlatform);

I actually didn't touch the logic of the introspection flag at all, the logic is the same as before the commit- but yeah, the logic was already bothering me and I had looking into better handling of the flag on my todo list ^^
Anyways, I've incorporated your suggested withIntrospection logic, thanks!
