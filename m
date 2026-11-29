From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokefinder: 4.3.2 -> 4.4.2
Date: Sun, 29 Nov 2026 13:42:05 +0000
Message-ID: <590518.rc4731617566@nixpkgs.nixlore.dev>
In-Reply-To: <590518.rc4724198508@nixpkgs.nixlore.dev>
References: <590518@nixpkgs.nixlore.dev> <590518.rc4724198508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590518#discussion_r4731617566
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokefinder/package.nix b/pkgs/by-name/po/pokefinder/package.nix
> @@ -28,29 +39,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        '#if (defined(__GNUC__) || defined(__clang__)) && (defined(__i386__) || defined(__x86_64__))'
>    '';
> 
> +  # Dependencies upstream downloads with FetchContent
> +  cmakeFlags = [
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GF2" "${gf2-src}")
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZSTD" "${zstd.src}")

Done, thank you!
