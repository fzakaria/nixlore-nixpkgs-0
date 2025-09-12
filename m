From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.4.5 -> 2.5.0
Date: Fri, 12 Sep 2025 18:24:25 +0000
Message-ID: <441719.rc2345100737@nixpkgs.nixlore.dev>
In-Reply-To: <441719.rc2344977021@nixpkgs.nixlore.dev>
References: <441719@nixpkgs.nixlore.dev> <441719.rc2344977021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441719#discussion_r2345100737
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -187,6 +187,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=watcher"
>      "--skip=node_unit_tests::_fs_watch_test"
>      "--skip=js_unit_tests::fs_events_test"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [

I tried this quickly and it made that specific test pass, but `LD_PRELOAD` messes with the Deno permission system unfortunately:

```
deno-aarch64-linux> OUTPUT
deno-aarch64-linux> NotCapable: Requires --allow-run permissions to spawn subprocess with LD_PRELOAD environment variable. Alternatively, spawn with the environment variable unset.
deno-aarch64-linux>     at spawnChildInner (ext:deno_process/40_process.js:188:17)
deno-aarch64-linux>     at spawn (ext:deno_process/40_process.js:430:10)
deno-aarch64-linux>     at Command.output (ext:deno_process/40_process.js:508:12)
deno-aarch64-linux>     at file:///build/source/tests/testdata/run/089_run_allow_list.ts:2:32 {
deno-aarch64-linux>   name: "NotCapable"
deno-aarch64-linux> }
```
