From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.types: small performance improvements
Date: Thu, 07 May 2026 23:18:15 +0000
Message-ID: <517843.rc3205218253@nixpkgs.nixlore.dev>
In-Reply-To: <517843.patch.db9c713393c7@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev> <517843.patch.db9c713393c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843#discussion_r3205218253
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -76,6 +75,8 @@ let
>      ;
>    inherit (lib.path) hasStorePathPrefix;
>  
> +  filterAttrValues = pred: set: removeAttrs set (filter (name: !pred set.${name}) (attrNames set));

Might be a candidate for lib function
