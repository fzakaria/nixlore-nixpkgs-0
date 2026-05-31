From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib: remove assertMsg, throwIf, and throwIfNot usage
Date: Sun, 31 May 2026 15:44:39 +0000
Message-ID: <524523.rc3330493493@nixpkgs.nixlore.dev>
In-Reply-To: <524523.patch.ed29e1b03101@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev> <524523.patch.ed29e1b03101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523#discussion_r3330493493
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1570,15 +1570,14 @@ rec {
> [...]
> -      (
> -        let
> -          firstChar = substring 0 1 str;
> -          rest = substring 1 (stringLength str) str;
> -        in
> -        addContextFrom str (toUpper firstChar + toLower rest)
> -      );
> +    if !(isString str) then

[nit]


```suggestion
    if !isString str then
```
