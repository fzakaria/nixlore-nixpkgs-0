From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macaulay2: revamp documentation generation
Date: Tue, 17 Nov 2026 23:54:05 +0000
Message-ID: <589657.rc4607392140@nixpkgs.nixlore.dev>
In-Reply-To: <589657.patch.ef90a1d4c339@nixpkgs.nixlore.dev>
References: <589657@nixpkgs.nixlore.dev> <589657.patch.ef90a1d4c339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589657#discussion_r4607392140
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -58,8 +59,14 @@
> [...]
>  
> -  downloadDocs ? true,
> +  disableDocs ? false,
> +  downloadDocs ? !disableDocs,
>  }:
> +let
> +  # disableDocs takes precedence
> +  _downloadDocs = !disableDocs && downloadDocs;

Maybe we can use an `assert disableDocs -> !downloadDocs`, so that we don't need `_downloadDocs`?
