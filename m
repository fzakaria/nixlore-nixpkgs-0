From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Wed, 02 Sep 2026 20:09:45 +0000
Message-ID: <559197.rc3918194093@nixpkgs.nixlore.dev>
In-Reply-To: <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev> <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#discussion_r3918194093
X-GitHub-Login: PerchunPak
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

Two small changes:

1. `--replace-fail` should always be used instead of `--replace` 
2. `.so` breaks on Darwin, so you should use `stdenv.hostPlatform.extensions.sharedLibrary` (Darwin uses `.dylib`)

```suggestion
    postPatch =
      let
        ext = stdenv.hostPlatform.extensions.sharedLibrary;
        notmuchLib = "${lib.getLib notmuch}/lib/libnotmuch${ext}";
      in
      # bash
      ''
        substituteInPlace lua/notmuch/cnotmuch.lua \
          --replace-fail 'ffi.load("notmuch")' 'ffi.load("${notmuchLib}")'
      '';
```

`# bash` is for treesitter to recognize that the string below is a piece of bash code
