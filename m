From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 15:14:14 +0000
Message-ID: <508532.rc3065138009@nixpkgs.nixlore.dev>
In-Reply-To: <508532.rc3064901259@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev> <508532.rc3064901259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#discussion_r3065138009
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -28,32 +29,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      # Changing the pnpm version requires updating `pnpmDeps.hash`.
> -      extraArgs = [ "--version=skip" ];
> -    })
> -  ];
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "HOME=$(mktemp -d) podman-desktop --version";

Not to the extent of my knowledge, I don't see it exposed.
Isn't the `HOME=$(mktemp -d)` achieving the same? 

Am I wrong in my understanding that only these are exposed to us:
```
 testVersion =
    {
      package,
      command ? "${package.meta.mainProgram or package.pname or package.name} --version",
      version ? package.version,
    }
```

---

I'm trying to take this as a learning opportunity, so please bear with me, @booxter , and teach me the nix-way 🙏🏻
