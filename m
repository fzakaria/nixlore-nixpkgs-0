From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Fri, 27 Feb 2026 17:02:33 +0000
Message-ID: <492341.rc2865308326@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2856570996@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2856570996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2865308326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libraop/package.nix b/pkgs/by-name/li/libraop/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "music-assistant";
> +    repo = "libraop";
> +    # we try to closely match the commit used in the last music-assistant release from
> +    # https://github.com/music-assistant/server/tree/dev/music_assistant/providers/airplay/bin
> +    rev = "f49284282ea4ea740d07fabc230b4182f8c69a74";
> +    fetchSubmodules = true;

the submodules from https://github.com/philippe44/libraop :

crosstools is from the author and not in nixpkgs.
curve25519 is a fork from the author but the original or any library named like this is not available.
dmap-parser shares the fate of crosstools.
libcodecs is for codecs which I first thought we can unvendor but over half of the are also from the author and the remaining few are from xiph. I don't think that is worth it the work.
libmdns is a combination of 2 mdns libraries, also from the author.
And lastely, the same for libpthreads4w and I think it is only relevant for windows.

So, I don't think we gain much by unvendoring them. If they end up in nixpkgs through some other mean, I would be fully open to unvendor them then.
