From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vimPlugins: remove `buildVimPlugin` from overrides.nix
Date: Sat, 30 Aug 2025 20:06:03 +0000
Message-ID: <438708.rc2312086156@nixpkgs.nixlore.dev>
In-Reply-To: <438708.patch.c90c292cef02@nixpkgs.nixlore.dev>
References: <438708@nixpkgs.nixlore.dev> <438708.patch.c90c292cef02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438708#discussion_r2312086156
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3,7 +3,6 @@
>    stdenv,
>    # nixpkgs functions
>    buildGoModule,
> -  buildVimPlugin,

practical approach for preventing this from happening in the future:

```
{ ... args ... }:
let
  buildVimPlugin = throw "this is only for overrides, stupid!";
in
...
```

Even if somebody adds it back, they *will* hit the throw, because it's shadowed.
