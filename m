From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 15:43:40 +0000
Message-ID: <531037.rc3404533660@nixpkgs.nixlore.dev>
In-Reply-To: <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3404533660
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  coreutils,
> +  polkit-stdin-agent,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "run0-sudo-shim";

```suggestion
  pname = "run0-sudo-shim-unwrapped";
```
If you intend to add a wrapper, this package should probably be suffixed with `-unwrapped`, and a wrapped package should be added along these lines:

```nix
{
  run0-sudo-shim-unwrapped,
  systemd,
  makeWrapper,
  lib,
}:
symlinkJoin {
  inherit (run0-sudo-shim-unwrapped) version;
  pname = "run0-sudo-shim";

  paths = [ run0-sudo-shim-unwrapped ];

  nativeBuildInputs = [ makeWrapper ];
  postInstall = ''
    for i in $out/bin/*; do
      wrapProgram $i --set PATH ${lib.makeBinPath [ systemd ]}
    done
  '';
}
```
Then a module can do `run0-sudo-shim.override { systemd = config.systemd.package; }` while only rebuilding the symlink join.

I didn't yet add a package that warranted such wrapping, but i *think* this is the proper way of doing this.

Also don't forget meta for the wrapped package. You *can* inherit meta, but then you have to be explicit about what you inherit (or else `meta.position` will be inherited too):

```nix
  inherit (run0-sudo-shim-unwrapped)
    changelog
    description
    maintainers
    mainProgram
    license;
```

I am not quite sure how you'd go about downstream packages trying to depend on this shim. Either point those to `-unwrapped` and accept `run0` coming from system path, or point them at the default wrapped package and accept pulling from systemd package, not the version in config.
It may also make sense to point to `systemdMinimal` instead of `systemd` by default.
