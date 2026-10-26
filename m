From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: fix build with Qt 6.12
Date: Mon, 26 Oct 2026 11:58:19 +0000
Message-ID: <579186.rc4376944251@nixpkgs.nixlore.dev>
In-Reply-To: <579186.rc4376900129@nixpkgs.nixlore.dev>
References: <579186@nixpkgs.nixlore.dev> <579186.rc4376900129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579186#discussion_r4376944251
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klayout/package.nix b/pkgs/by-name/kl/klayout/package.nix
> @@ -28,6 +29,17 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-ZNljSRX7zAS8owzc6qxwsU2CBjS7j1IFzKeNh1DOlBU=";
>    };
>  
> +  # Qt 6.12 made QXmlStreamEntityResolver::resolveEntity final, which this
> +  # generated binding still overrode: https://github.com/KLayout/klayout/issues/2515
> +  # Not merged upstream yet (reported in that issue); points at the fix
> +  # commit on a fork pending maintainer review.

Filing a PR for klayout is restricted to collaborators, I wasn't able to open one. I'm waiting on an answer in the issue.
