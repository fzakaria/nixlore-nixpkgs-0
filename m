From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Wed, 07 Jan 2026 11:42:11 +0000
Message-ID: <477208.rc2668109822@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2662499185@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2662499185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2668109822
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -62,7 +62,7 @@ let
>            '';
>          in
>          if !(lib.isFunction args) && (args ? stdenv) then
> -          applyMsgStdenvArg (f'.override { inherit (args) stdenv; } (removeAttrs args [ "stdenv" ]))
> +          f'.override { stdenv = applyMsgStdenvArg args.stdenv; } (removeAttrs args [ "stdenv" ])

> IIUC/IIRC, there will still be warnings, as Nix currently evaluates the attribute names (keys) of an attribute set strictly, causing `(f args)` in `((f args) // { a = 1; }).a` to be evaluated for its attribute names. As `f` happens to be `stdenv.mkDerivation`, `((stdenv.mkDerivation args) // { override = ...; }).override` will be affected by warnings attached to `stdenv`.

In the repl, I've validated that this kinda depends on how strictly the specific arg is needed to evaluate the `prev` override layer:

```
nix-repl> (pkgs.hello.override { lib = builtins.trace "hi" pkgs.lib; }).override { inherit (pkgs) lib; }
trace: hi
«derivation /nix/store/zvs7lrrhcqdk4cnhfr48ddypz32c8344-hello-2.12.2.drv»

nix-repl> (pkgs.hello.override { stdenv = builtins.trace "hi" pkgs.stdenv; }).override { inherit (pkgs) stdenv; }
trace: hi
«derivation /nix/store/zvs7lrrhcqdk4cnhfr48ddypz32c8344-hello-2.12.2.drv»

nix-repl> (pkgs.hello.override { testers = builtins.trace "hi" pkgs.testers; }).override { inherit (pkgs) testers; }
«derivation /nix/store/zvs7lrrhcqdk4cnhfr48ddypz32c8344-hello-2.12.2.drv»
```

When overriding `pkgs.hello` in the example above, `lib` and `stdenv` are strictly needed in every override layer, so the shadowed values are evaluated. However, `testers` is used more lazily, so its shadowed value isn't evaluated.
