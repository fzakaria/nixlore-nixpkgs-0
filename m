From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 01 Jun 2026 11:34:17 +0000
Message-ID: <487711.rc3333781042@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3333781042
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,186 @@
> [...]
> +]
> +```
> +Notice that the second argument is the path to the `asar`. When the `ELECTRON_FORCE_IS_PACKAGED` is true, it is the following:
> +```js
> +[
> +  "/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaa-electron/bin/electron",
> +  "--version"
> +]

AFAICT this is not true.

`process.argv` is always `[path/to/electron, path/to/app.asar, first-arg] when running via the original electron instead of the copied one.

Setting `ELECTRON_FORCE_IS_PACKAGED` just forces `app.isPackaged` to be true, it doesn't change `process.argv` layout.


Apps that take arguments do something like this to calculate what their args are:
`const args = process.argv.slice(app.isPackaged ? 1 : 2)`
However this doesn't work if we force `app.isPackaged`, but `process.argv` is still the "dev" layout.

This is one of the things that can be broken by setting `ELECTRON_FORCE_IS_PACKAGED=1`.

But then if it supposedly breaks many things, why do apps set it?

E.g. some apps try to search different directories for bundled files when `isPackaged` is true, since `electron-builder` moves files around.

I will bring more examples later, but I'm still experimenting with something currently.
