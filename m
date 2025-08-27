From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable fzf-lua picker for CodeCompanion on Darwin platforms
Date: Wed, 27 Aug 2025 06:25:49 +0000
Message-ID: <436959.rc2302986273@nixpkgs.nixlore.dev>
In-Reply-To: <436959.patch.42b41355a5b6@nixpkgs.nixlore.dev>
References: <436959@nixpkgs.nixlore.dev> <436959.patch.42b41355a5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436959#discussion_r2302986273
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -655,10 +655,14 @@ in
>        blink-cmp
>        nvim-cmp
>        # Optional pickers
> -      fzf-lua
>        mini-nvim
>        snacks-nvim
>        telescope-nvim
> +    ] ++ lib.optionals !stdenv.hostPlatform.isDarwin [

```suggestion
    ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
```
