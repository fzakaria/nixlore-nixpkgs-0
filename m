From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-mac: 2.25.22.79 -> 26.8.76
Date: Sat, 14 Mar 2026 03:17:54 +0000
Message-ID: <499740.rc2934577654@nixpkgs.nixlore.dev>
In-Reply-To: <499740.patch.8c4b1cce3de3@nixpkgs.nixlore.dev>
References: <499740@nixpkgs.nixlore.dev> <499740.patch.8c4b1cce3de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499740#discussion_r2934577654
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
> @@ -41,8 +41,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        common-updater-scripts
>      ];
>      text = ''
> -      url=$(curl --silent "https://web.whatsapp.com/desktop/mac_native/updates/?branch=relbranch&configuration=Release")
> -      version=$(echo "$url" | xmlstarlet sel -t -v "substring-before(substring-after(//enclosure/@url, 'version='), '&')")
> +      feed_url="https://web.whatsapp.com/desktop/mac_native/updates/?branch=relbranch&configuration=Release"
> +      version=$(curl --silent "$feed_url" | xmlstarlet sel -N sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle" -t -v "//sparkle:shortVersionString")

In `updateScript`, the XPath `//sparkle:shortVersionString` will match *all* `shortVersionString` nodes in the appcast. `xmlstarlet sel -v` concatenates multiple matches, which can yield an invalid version string if the feed contains multiple `<item>` entries (the old logic effectively picked a single enclosure). Please scope the XPath to a single item (e.g., first/latest item) so the updater deterministically extracts one version.
