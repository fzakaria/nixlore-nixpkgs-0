From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlxbf-bootctl: various
Date: Mon, 28 Sep 2026 16:29:22 +0000
Message-ID: <567268.rc4124617107@nixpkgs.nixlore.dev>
In-Reply-To: <567268@nixpkgs.nixlore.dev>
References: <567268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567268#discussion_r4124617107
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -2081,6 +2081,44 @@ rec {
> [...]
> +    => "1.9.11"
> +    getVersion "macaulay2-1.26.06"
> +    => "1.26.06"
> +    ```
> +
> +    :::
> +  */
> +  getStableVersion =

New lib functions should come in their own commit (and realistically their own PR).
Also, this would be better written as:
```nix
getStableVersion =
  let
    matchUnstableVersion = match "(.+)-unstable-[[:digit:]]{4}-[[:digit:]]{2}-[[:digit:]]{2}";
  in
  x:
  let
    ver = getVersion x;
    res = matchUnstableVersion ver;
  in
  if res != null then head res else ver;
```
