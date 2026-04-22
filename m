From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.0
Date: Wed, 22 Apr 2026 19:06:04 +0000
Message-ID: <512341.rc3126311766@nixpkgs.nixlore.dev>
In-Reply-To: <512341.patch.22ef52fdc90b@nixpkgs.nixlore.dev>
References: <512341@nixpkgs.nixlore.dev> <512341.patch.22ef52fdc90b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512341#discussion_r3126311766
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart/package.nix b/pkgs/by-name/st/stalwart/package.nix
> @@ -173,6 +177,38 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      # thread 'store::search_tests' (912386) panicked at tests/src/store/mod.rs:116:10:
>      # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
>      "store::search_tests"
> +    # Missing or invalid store type. Try running `STORE=<store_type> cargo test`: NotPresent

What about adding

```
preCheck = ''
  export STORE=Sqlite
'';
```

or `env.STORE = "Sqlite"`

(or whatever is needed to have it use the sqlite store)
