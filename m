From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Fri, 09 Oct 2026 19:47:56 +0000
Message-ID: <549682.rc4233970405@nixpkgs.nixlore.dev>
In-Reply-To: <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4233970405
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +    license = lib.licenses.agpl3Only;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +  };
> +
> +  grimmory-frontend = stdenv.mkDerivation (finalAttrs: {

I'd recommend moving this out of the let binding directly into the package as an attribute. Along with moving the shared bindings above directly into the main package and eliminating the let block completely. Then you can inherit from the outer package, making overrides cleaner. Here's an example https://github.com/NixOS/nixpkgs/blob/e7439b6b14ad3cc35d05608ebca9bce01a25f5f8/pkgs/by-name/vi/vikunja/package.nix#L59-L61 . The package is in a separate file in vikunja for readability, but it isn't a requirement. Note how the frontend package inherits from the main's finalAttrs.

A simple example of overriding then is cleaner, rather than having to override src/version for the frontend package separately.

```nix
nix-repl> (grimmory.overrideAttrs {version="1.0";__intentionallyOverridingVersion = true;}).grimmory-frontend.version
"3.5.0"
                                                                                                                                                                                                                                                                                                                                            
nix-repl> (vikunja.overrideAttrs {version="1.0";__intentionallyOverridingVersion = true;}).frontend.version
"1.0"
```

vikunja also has a second example in the desktop package, but it is truly a separate package so is in passthru.
