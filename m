From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common-updater-scripts: refactor
Date: Mon, 28 Sep 2026 13:33:28 +0000
Message-ID: <560016.rc4122743943@nixpkgs.nixlore.dev>
In-Reply-To: <560016.patch.d548c5f6969f@nixpkgs.nixlore.dev>
References: <560016@nixpkgs.nixlore.dev> <560016.patch.d548c5f6969f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560016#discussion_r4122743943
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-archive-two-levels-versions b/pkgs/common-updater/scripts/list-archive-two-levels-versions
> @@ -40,14 +40,12 @@ fi
>  
>  # by default set url to the base dir of the first url in src.urls
>  if [[ -z "$url" ]]; then
> -    url="$(nix-instantiate $systemArg --eval -E \

This looks like it changes functionality. **Edit:** Never mind, the variable was undefined anyway.

Looks like `--raw` was [added in 2.26](https://github.com/NixOS/nix/pull/12119), that should probably be old enough to use.
