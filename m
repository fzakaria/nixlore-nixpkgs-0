From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindwtr: init at 1.1.0
Date: Sun, 26 Jul 2026 19:16:43 +0000
Message-ID: <545524.rc3653229506@nixpkgs.nixlore.dev>
In-Reply-To: <545524.patch.22b4b655a929@nixpkgs.nixlore.dev>
References: <545524@nixpkgs.nixlore.dev> <545524.patch.22b4b655a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545524#discussion_r3653229506
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindwtr/package.nix b/pkgs/by-name/mi/mindwtr/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +    dontFixup = true;
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";
> +    outputHash = "sha256-l/XqKMX83QXjUdMPNIybBBUJYop6cKMX6laSdblg+kA=";
> +  };
> +in
> +rustPlatform.buildRustPackage {

You should use mkDerivation's `finalAttrs` pattern where possible. E.g. the call to the derivation builder would look like:

```nix
rustPlatform.buildRustPackage (finalAttrs:
let
  bunDeps = stdenvNoCC.mkDerivation {
    pname = "${finalAttrs.pname}-bun-deps";
    ...
  };
in {
  pname = "mindwtr";
  preConfigure = ''
    ...
    cp -r ${bunDeps}/node_modules ./node_modules
    ...
  '';
})
```

See https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes
