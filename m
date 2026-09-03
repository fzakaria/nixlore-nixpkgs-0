From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Thu, 03 Sep 2026 09:20:05 +0000
Message-ID: <557438.rc3923015043@nixpkgs.nixlore.dev>
In-Reply-To: <557438.rc3916159384@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.rc3916159384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3923015043
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      pnpm = pnpm_11;
> +      fetcherVersion = 4;
> +      hash = "sha256-eMpoFe+TfD1MVQM4JrXrfgc4MNjkeDT3GAVXJ8sbp/A=";
> +    };

Indeed, if you write:
```nix
  buildPhase = ''
    cp ${finalAttrs.passthru.child} $out/child
  '';

  passthru.child = mkDerivation {...};
```
Then when you override `passthru.child`, your reference to `finalAttrs.passthru.child` will use the new version, and `buildPhase` will be (correctly) modified to use the new attribute.

What the manual is saying is that, unless explicitly referenced in the derivation, `passthru` attributes are not passed to the builder -- this is useful for e.g: `passthru.tests.my-nixos-test`, which doesn't rebuild the package whenever the NixOS test driver is modified.

---

I think most derivations I've seen seem to use `passthru.<name>` for dependant derivations (e.g: frontends, data dependencies), but I haven't done a large survey of Nixpkgs to compare which approach is more popular. Feel free to ignore me (that's why it's a nit) 🤷.
