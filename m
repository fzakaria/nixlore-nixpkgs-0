From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: converge hash attributes and reference from `finalAttrs.hash`
Date: Fri, 30 Jan 2026 13:51:04 +0000
Message-ID: <463871.c3823869003@nixpkgs.nixlore.dev>
In-Reply-To: <463871@nixpkgs.nixlore.dev>
References: <463871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463871#issuecomment-3823869003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That did not fix the actual issue I had I am afraid.

That should throw an error that the hash type is not found
```
bluez-headers.src.overrideAttrs (_: { hash = ""; })
```
like 
```
bluez-headers.src.overrideAttrs (_: { outputHash = ""; })
```
does.

This makes overrides like this

```
package = pkgs.bluez5-experimental.overrideAttrs (oldAttrs: let
  version = assert lib.assertMsg (oldAttrs.version == "5.83") "Remove bluez override"; "5.84";
in {
  inherit version;

  # TODO: simplify when https://github.com/NixOS/nixpkgs/pull/459488 or https://github.com/NixOS/nixpkgs/pull/459487 is merged
  src = pkgs.bluez-headers.src.overrideAttrs (_: {
    inherit version;
    outputHash = "sha256-EIUi2QnSIFgTmb/sk9qrYgNVOc7vPdo+eZcHhcY70kw=";
  });
});
```

silently fail and pretty complex to achieve.
