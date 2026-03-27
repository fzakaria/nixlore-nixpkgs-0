From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 08:20:42 +0000
Message-ID: <503858.rc2999616066@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r2999616066
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -222,7 +222,7 @@ let
>                recurse (prefix + (if prefix == "." then "" else ".") + escapedName) item.${name}
>              ) (attrNames item)
>            else if isList item then
> -            imap0 (index: item: recurse (prefix + "[${toString index}]") item) item
> +            imap0 (index: item: recurse (prefix + ''."${toString index}"'') item) item

Why this change exactly?
