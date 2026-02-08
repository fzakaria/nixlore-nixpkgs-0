From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: 2.20250913.0 -> 2.20260207.0
Date: Sun, 08 Feb 2026 07:08:00 +0000
Message-ID: <488234.rc2778701913@nixpkgs.nixlore.dev>
In-Reply-To: <488234.patch.03e0392f5c9a@nixpkgs.nixlore.dev>
References: <488234@nixpkgs.nixlore.dev> <488234.patch.03e0392f5c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488234#discussion_r2778701913
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidious/update.sh b/pkgs/by-name/in/invidious/update.sh
> @@ -51,7 +51,7 @@ json_set '.invidious.date' "$date"
>  json_set '.invidious.commit' "$commit"
>  json_set '.invidious.version' "$new_version"
>  
> -new_hash=$(nix-prefetch -I 'nixpkgs=../../../..' "$pkg")
> +new_hash=$(nix-prefetch -I 'nixpkgs=../../..' "$pkg")

This change let me progress beyond this issue:
```
λ ./update.sh
fetching https://github.com/iv-org/invidious.git...
From https://github.com/iv-org/invidious
 * branch              master     -> FETCH_HEAD
updating to v2.20260207.0
error:
       … while evaluating attribute 'bash_vars'

       … while evaluating attribute 'drv_path'

       … while calling the 'head' builtin
         at /home/isker/nixpkgs/lib/attrsets.nix:1713:13:
         1712|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1713|             head values
             |             ^
         1714|           else

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'getRevWithTag' missing
       at /home/isker/nixpkgs/pkgs/build-support/fetchgithub/default.nix:190:21:
          189|                 ;
          190|               rev = fetchgit.getRevWithTag {
             |                     ^
          191|                 inherit (finalAttrs) tag;
```
