From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockoutcitylauncher: init at 2.4.6
Date: Thu, 13 Aug 2026 16:13:42 +0000
Message-ID: <550811.rc3777065942@nixpkgs.nixlore.dev>
In-Reply-To: <550811.patch.7817c77a65fd@nixpkgs.nixlore.dev>
References: <550811@nixpkgs.nixlore.dev> <550811.patch.7817c77a65fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550811#discussion_r3777065942
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knockoutcitylauncher/package.nix b/pkgs/by-name/kn/knockoutcitylauncher/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kocxyz";
> +    repo = "Launcher";
> +    tag = "v${version}";
> +    hash = "sha256-INwJ6j1KNm9ABETN0bwUijFS4stM2LQdjDMSMprwQTQ=";
> +  };
> +in
> +buildNpmPackage rec {

please don't use `rec` and don't reuse attributes from the package in other attributes.

the right way to do it is like this:

```nix
buildNpmPackage (finalAttrs: {
  version = "1.2.3";

  installPhase = ''
    mkdir $out/foo/${finalAttrs.version}
  '';
})
```

the reason is that whenever someone later does `pkgs.yourpackage.overrideAttrs (_: { version = "1.2.5"; })`, this is the only way this would actually be picked up.
