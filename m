From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: patch trigger paths
Date: Thu, 23 Oct 2025 11:00:40 +0000
Message-ID: <453115.rc2454734018@nixpkgs.nixlore.dev>
In-Reply-To: <453115.rc2441594161@nixpkgs.nixlore.dev>
References: <453115@nixpkgs.nixlore.dev> <453115.rc2441594161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453115#discussion_r2454734018
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/fix-trigger-paths.patch b/pkgs/by-name/fl/flatpak/fix-trigger-paths.patch
> @@ -0,0 +1,39 @@
> [...]
> ++++ b/triggers/gtk-icon-cache.trigger	2025-10-18 11:48:35.308576967 +0900
> +@@ -1,10 +1,10 @@
> + #!/bin/sh
> + 
> +-if command -v gtk-update-icon-cache >/dev/null && test -d "$1/exports/share/icons/hicolor"; then
> +-    cp /usr/share/icons/hicolor/index.theme "$1/exports/share/icons/hicolor/"
> ++if test -d "$1/exports/share/icons/hicolor"; then
> ++    @coreutils@/bin/cp @hicolorIconTheme@/share/icons/hicolor/index.theme "$1/exports/share/icons/hicolor/"

For some reason, this entire package drv seems to avoid wrapping the package and instead passing the deps this way, is there a reason for this?

Note: I am pretty much happy with the current state of the PRs as I don't see these patches changing soon.
