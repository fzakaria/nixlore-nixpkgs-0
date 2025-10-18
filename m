From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: init at 1.19.16.1
Date: Sat, 18 Oct 2025 14:18:27 +0000
Message-ID: <453173.rc2442441132@nixpkgs.nixlore.dev>
In-Reply-To: <453173.patch.1bad2e068506@nixpkgs.nixlore.dev>
References: <453173@nixpkgs.nixlore.dev> <453173.patch.1bad2e068506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453173#discussion_r2442441132
X-GitHub-Login: niklaskorz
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

```suggestion
    mv packaging/org.wesnoth.Wesnoth.desktop packaging/org.wesnoth.Wesnoth${suffix}.desktop
    mv packaging/org.wesnoth.Wesnoth.appdata.xml packaging/org.wesnoth.Wesnoth${suffix}.appdata.xml

    substituteInPlace packaging/org.wesnoth.Wesnoth${suffix}.desktop \
      --replace-fail "Name=Battle for Wesnoth" "Name=Battle for Wesnoth${suffix}" \
      --replace-fail "Exec=sh -c \"wesnoth >/dev/null 2>&1\"" "Exec=sh -c \"wesnoth${suffix} >/dev/null 2>&1\"" \
      --replace-fail "Exec=sh -c \"wesnoth -e  >/dev/null 2>&1\"" "Exec=sh -c \"wesnoth${suffix} -e  >/dev/null 2>&1\""

    substituteInPlace packaging/org.wesnoth.Wesnoth${suffix}.appdata.xml \
      --replace-fail "<name>Battle for Wesnoth</name>" "<name>Battle for Wesnoth${suffix}</name>" \
      --replace-fail "org.wesnoth.Wesnoth" "org.wesnoth.Wesnoth${suffix}" \
      --replace-fail "<binary>wesnoth</binary>" "<binary>wesnoth${suffix}</binary>" \
      --replace-fail "<binary>wesnothd</binary>" "<binary>wesnothd${suffix}</binary>"

    substituteInPlace CMakeLists.txt \
      --replace-fail "org.wesnoth.Wesnoth.desktop" "org.wesnoth.Wesnoth${suffix}.desktop" \
      --replace-fail "org.wesnoth.Wesnoth.appdata.xml" "org.wesnoth.Wesnoth${suffix}.appdata.xml"
```
Final suggestion, besides that LGTM, will also test in a moment
