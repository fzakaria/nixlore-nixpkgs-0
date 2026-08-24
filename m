From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umple: 1.37.0 -> 1.37.1, tweak update script
Date: Mon, 24 Aug 2026 21:32:29 +0000
Message-ID: <553747.rc3847643425@nixpkgs.nixlore.dev>
In-Reply-To: <553747.rc3847527453@nixpkgs.nixlore.dev>
References: <553747@nixpkgs.nixlore.dev> <553747.rc3847527453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553747#discussion_r3847643425
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umple/versions.json b/pkgs/by-name/um/umple/versions.json
> @@ -1,12 +1,11 @@
> [...]
> +    "longVersion": "1.37.1.8673.860b8c752",
> +    "revision": "860b8c752",
> +    "commitCount": "8673"
>    },
>    "umpleJar": {
> -    "url": "https://github.com/umple/umple/releases/download/v1.37.0/umple-1.37.0.8542.3a8c87689.jar",
> -    "hash": "sha256-pBHHbURbe7B5A11tShvHGlSO4XMJPcdM7Iy+ph3PxAE="
> +    "url": "https://github.com/umple/umple/releases/download/v1.37.1/umple-1.37.1.8672.ffc0b7ae3.jar",

Yes, just because the upstream JAR seems to be built on the commit _before_ the version tag is created. e.g. for [the latest release](https://github.com/umple/umple/releases/tag/v1.37.1), the tag v1.37.1 is on commit umple/umple@32c867cd80141e8d63f5ae6b6ab18ba1475dcae6, but the build info in the filename indicates that the JAR is actually from that commit's parent, i.e. umple/umple@ffc0b7ae3ef26f3e3c5278780d5148ed993a1cd4

The update script is currently set up to use the commit count and hash from the actual revision being used.
