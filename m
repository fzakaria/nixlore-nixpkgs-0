From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] libreoffice-still: mark as vulnerable, libreoffice-fresh: 26.2.1.2 -> 26.2.7.3
Date: Mon, 23 Nov 2026 10:20:12 +0000
Message-ID: <589828.rc4664415616@nixpkgs.nixlore.dev>
In-Reply-To: <589828.patch.b6fa7e991e15@nixpkgs.nixlore.dev>
References: <589828@nixpkgs.nixlore.dev> <589828.patch.b6fa7e991e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589828#discussion_r4664415616
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -877,6 +876,11 @@ stdenv.mkDerivation (finalAttrs: {
>    requiredSystemFeatures = [ "big-parallel" ];
>  
>    meta = {
> +    knownVulnerabilities = lib.optionals (lib.versionOlder version "26.2.7.3") [
> +      "LibreOffice 26.2 reached its end of life in June 2026."
> +      "CVE-2026-104692"
> +      "CVE-2026-104007"
> +    ];

Hey, I think there are two issues here:
1. collabora and collabora-coda use a different versioning system that doesn't directly correspond with the libreoffice versioning. Their 26.04.xx-y (not packaged in nixpkgs yet) is higher than 26.2.7.3, so it passes the check, while it might still be vulnerable. The same will also happen in the other direction. I'm not even sure if they have any version with the fixes shipped, since the [latest version](https://gerrit.collaboraoffice.com/plugins/gitiles/core/+/refs/tags/co-26.04.1-3) is from November 5th.
2. This was not applied on master, but from what I can tell collabora and collabora-coda are both vulnerable on master with their versions being 25.04.9-4 and 25.04.9.2-2, last updated 8 and 7 months ago.

@leona-ya any idea how to proceed with these issues?
