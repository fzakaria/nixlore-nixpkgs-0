From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 09:47:19 +0000
Message-ID: <536489.rc3490759542@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3490759542
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/openscad-packages.nix b/pkgs/top-level/openscad-packages.nix
> @@ -0,0 +1,10 @@
> +{
> +  lib,
> +  newScope,
> +  openscad,
> +  buildOpenSCADPackage,
> +}:
> +
> +lib.makeScope newScope (self: {

We could recurse into the packages for package searching and evaluation tests.

```suggestion
lib.makeScope newScope (self: lib.recurseIntoAttrs {
```
