From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 02 Jul 2026 07:27:56 +0000
Message-ID: <536489.rc3511222798@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3511222798
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/openscad-packages.nix b/pkgs/top-level/openscad-packages.nix
> @@ -0,0 +1,13 @@
> [...]
> +}:
> +
> +lib.makeScope newScope (
> +  self:
> +  lib.recurseIntoAttrs {
> +    inherit openscad buildOpenSCADPackage;
> +  }
> +)

I noticed that you would expect `openscadPackages` be extended with `overrideScope`, however, `openscadPackagesExtended.oopenscad.withPackages` won't utilise the extended scope.

```suggestion

let
  openscadOrig = openscad;
in
lib.makeScope newScope (
  self:
  lib.recurseIntoAttrs {
    buildOpenSCADPackage = callPackage ../build-support/build-openscad-package { };
    openscad = openscadOrig.override { openscadPackages = self; };
  }
)
```

(You'll need to let `openscad.override` accept `openscadPackages` to apply this suggestion.)
