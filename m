From: "joncorv" <joncorv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmrs-gui: init at 1.5.1
Date: Wed, 03 Dec 2025 06:07:03 +0000
Message-ID: <467311.rc2583760749@nixpkgs.nixlore.dev>
In-Reply-To: <467311.rc2583581507@nixpkgs.nixlore.dev>
References: <467311@nixpkgs.nixlore.dev> <467311.rc2583581507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467311#discussion_r2583760749
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmrs/package.nix b/pkgs/by-name/nm/nmrs/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    wayland
> +    glib
> +    gobject-introspection
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  doCheck = false;

It's my understanding that there are, although-- Looking at the rust docs, perhaps I can simply disable this one test that attempts to initialize gtk4. What do you think? 

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#testing.

Something like:

```
rustPlatform.buildRustPackage {
  # ...
  checkFlags = [
    # reason for disabling test
    "--skip=example::tests:example_test"
  ];
}

```
