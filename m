From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Thu, 07 May 2026 15:26:52 +0000
Message-ID: <510698.rc3202648936@nixpkgs.nixlore.dev>
In-Reply-To: <510698.patch.ae142b573887@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev> <510698.patch.ae142b573887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#discussion_r3202648936
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -798,6 +805,174 @@ rec {
> [...]
> +              if isAttrs item && length (attrNames item) == 1 then
> +                peeled
> +                // {
> +                  inherit file key;
> +                  prio = if hasOrder then raw.priority else peeled.prio;
> +                }
> +              else
> +                throw "A definition for option `${showOption loc}' is not of type `${description}'. Each list element must be a single-key attribute set.";

This would also trigger when !isAttrs item
The error message seem generic enough though it would be nice to print the faulty definition in the error message?
