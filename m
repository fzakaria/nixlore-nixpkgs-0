From: "JackKelly-Bellroy" <JackKelly-Bellroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Thu, 19 Feb 2026 03:50:45 +0000
Message-ID: <470709.c3924538133@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3924538133
X-GitHub-Login: JackKelly-Bellroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` says that this change also broke the ability to statically link (via override) Go packages from `nixpkgs`. The following nix expression will no longer build on revision `83549e3ad2816a4ac1fd94de654b0590bf634dda` but will build on its immediate predecessor:

```nix
let
  nixpkgs = import ./. {
    overlays = [
      (final: prev: {
        jsonschema = prev.jsonschema.overrideAttrs (_: oldAttrs: {
          CGO_ENABLED = 0;
          ldflags = oldAttrs.ldflags ++ [ "-extldflags=-static" ];
          env.GOWORK = "off";
        });
      })
    ];
  };
in
nixpkgs.jsonschema
```

On or after 83549e3ad2816a4ac1fd94de654b0590bf634dda, the build fails with:
```
error: output '/nix/store/fhy5576sp4krafi2krf3b6v0zyiq6wfa-jsonschema-0.7.0' is not allowed to refer to the following paths:
         /nix/store/0a3dyfq09dnkw28ap2i450wjimvdmv6s-go-1.25.4
```
