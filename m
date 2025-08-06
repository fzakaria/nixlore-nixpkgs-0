From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: don't treat renames as rebuilds
Date: Wed, 06 Aug 2025 19:08:25 +0000
Message-ID: <431448.rc2258039534@nixpkgs.nixlore.dev>
In-Reply-To: <431448.rc2257961519@nixpkgs.nixlore.dev>
References: <431448@nixpkgs.nixlore.dev> <431448.rc2257961519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431448#discussion_r2258039534
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/diff.nix b/ci/eval/diff.nix
> @@ -18,13 +18,20 @@ let
> [...]
> +      rebuilds: [ <keys in the second object with values not present at all in first object> ],
>      }
>    */
>    diff =
> +    old: new:
>      let
>        filterKeys = cond: attrs: lib.attrNames (lib.filterAttrs cond attrs);
> +      oldOutputs = lib.pipe old [

Since `filterKeys` is a function itself, I suspect it doesn't matter.
