From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: init at 1.19.16.1
Date: Sat, 18 Oct 2025 14:44:42 +0000
Message-ID: <453173.rc2442449715@nixpkgs.nixlore.dev>
In-Reply-To: <453173.rc2442441132@nixpkgs.nixlore.dev>
References: <453173@nixpkgs.nixlore.dev> <453173.rc2442441132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453173#discussion_r2442449715
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -73,10 +79,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail "<name>Battle for Wesnoth</name>" "<name>Battle for Wesnoth Devel</name>" \
> +      --replace-fail "org.wesnoth.Wesnoth" "org.wesnoth.Wesnoth-devel" \
> +      --replace-fail "<binary>wesnoth</binary>" "<binary>wesnoth-devel</binary>" \
> +      --replace-fail "<binary>wesnothd</binary>" "<binary>wesnothd-devel</binary>"
> +
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "org.wesnoth.Wesnoth.desktop" "org.wesnoth.Wesnoth-devel.desktop" \
> +      --replace-fail "org.wesnoth.Wesnoth.appdata.xml" "org.wesnoth.Wesnoth-devel.appdata.xml"

I see, considering the previous changes it does makes sense to use that, good catch! Done! I built it one more time and checked all modified files are as expected, seems to be all good.
