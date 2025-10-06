From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove optional builtins prefixes from prelude functions
Date: Mon, 06 Oct 2025 23:57:19 +0000
Message-ID: <447403.rc2408993210@nixpkgs.nixlore.dev>
In-Reply-To: <447403@nixpkgs.nixlore.dev>
References: <447403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447403#discussion_r2408993210
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -1042,9 +1042,9 @@ New and extended interfaces:
>  - `lib.fetchers.normalizeHash`: Convert an attrset containing one of `hash`, `sha256` or `sha512` into one containing `outputHash{,Algo}` as accepted by `mkDerivation`.
>  - `lib.fetchers.withNormalizedHash`: Wraps a function which accepts `outputHash{,Algo}` into one which accepts `hash`, `sha256` or `sha512`.
>  - Various builtins are now reexported in a more standard way:
> -  - `lib.map` -> `lib.lists.map` -> `builtins.map`
> +  - `lib.map` -> `lib.lists.map` -> `map`
>    - `lib.intersectAttrs` -> `lib.attrsets.intersectAttrs` -> `builtins.intersectAttrs`
> -  - `lib.removeAttrs` -> `lib.attrsets.removeAttrs` -> `builtins.removeAttrs`
> +  - `lib.removeAttrs` -> `lib.attrsets.removeAttrs` -> `removeAttrs`

Should we revert those changes or extend them:

```diff
-  - `lib.map` -> `lib.lists.map` -> `builtins.map`
+  - `lib.map` -> `lib.lists.map` -> `builtins.map` -> `map`
   - `lib.intersectAttrs` -> `lib.attrsets.intersectAttrs` -> `builtins.intersectAttrs`
-  - `lib.removeAttrs` -> `lib.attrsets.removeAttrs` -> `builtins.removeAttrs`
+  - `lib.removeAttrs` -> `lib.attrsets.removeAttrs` -> `builtins.removeAttrs` -> `removeAttrs`
```
