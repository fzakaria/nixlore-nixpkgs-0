From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 15:26:59 +0000
Message-ID: <503858.rc3001658930@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc2999616066@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc2999616066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3001658930
X-GitHub-Login: ibizaman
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

This string has to match with the one produced by `setWithSecretsReplaced` which I copy hereunder:

```nix
sanitizePath "@.${concatMapStringsSep "." (n: ''"${n}"'') path}@"
```

It was much easier to make the string produced by `recursiveGetAttrsetWithJqPrefix` match the one above than the opposite. Distinguishing between lists with the `[0]` format and attrsets with the `.attr` format made the implementation more complicated for nothing. As this is just an implementation detail, I thought that would be fine.
