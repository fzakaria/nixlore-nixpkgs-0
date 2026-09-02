From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Wed, 02 Sep 2026 20:33:55 +0000
Message-ID: <559197.rc3918394441@nixpkgs.nixlore.dev>
In-Reply-To: <559197.rc3918194093@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev> <559197.rc3918194093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#discussion_r3918394441
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3161,6 +3167,26 @@ assertNoAdditions {
> [...]
> +      pandoc
> +      zip
> +    ];
> +
> +    postPatch = ''
> +      substituteInPlace lua/notmuch/cnotmuch.lua \
> +        --replace 'local nm = ffi.load("notmuch")' 'local nm = ffi.load("${notmuch}/lib/libnotmuch.so")'
> +    '';

Correction: I was conflating Neovim's native module loader with LuaJIT `ffi.load`. Neovim's `require` path searches for `.so` modules on Darwin, but an absolute path passed to `ffi.load` is opened unchanged. Since `notmuch` installs `libnotmuch.dylib` on Darwin, `stdenv.hostPlatform.extensions.sharedLibrary` is correct here. I confirmed this on `aarch64-darwin`: the current `.so` path fails `neovimRequireCheckHook`, while the extension-aware path builds successfully.
