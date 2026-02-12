From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglycin: fix patchVendorHook to support cross
Date: Thu, 12 Feb 2026 19:49:18 +0000
Message-ID: <489743.c3893051159@nixpkgs.nixlore.dev>
In-Reply-To: <489743@nixpkgs.nixlore.dev>
References: <489743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489743#issuecomment-3893051159
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks more correct than the existing implementation -- and if nobody beats me to it i'll check it in once i have some time to test it locally.

i believe the "proper" way to do this in a cross-friendly manner requires lifting the hook out of `passthru`. passthru attributes seem to not be spliced:

```
$ nix repl
nix-repl> :l
nix-repl> pkgsCross.aarch64-multiplatform.callPackage ({ libglycin }: libglycin.patchVendorHook.__spliced ) {}
error: attribute '__spliced' missing
```

v.s. toplevel `libglycin`, which has a `__spliced` member that `stdenv.mkDerivation` uses to distinguish between `nativeBuildInputs = [ libglycin ];` v.s. `buildInputs = [ libglycin ];` etc. 

some places in `pkgs/top-level/all-packages.nix` lift these things into the toplevel to deal with this. e.g. search for the line that says `wafHook = waf.hook;`

```
nix-repl> pkgsCross.aarch64-multiplatform.callPackage ({ waf }: waf.hook.__spliced ) {}
error: attribute '__spliced' missing
nix-repl> pkgsCross.aarch64-multiplatform.callPackage ({ wafHook }: wafHook.__spliced ) {}
{
  buildBuild = «derivation /nix/store/h7r84jn376pyw64awyp4v9xfdfm42x16-waf-setup-hook.drv»;
  buildHost = «derivation /nix/store/h7r84jn376pyw64awyp4v9xfdfm42x16-waf-setup-hook.drv»;
  buildTarget = «derivation /nix/store/h7r84jn376pyw64awyp4v9xfdfm42x16-waf-setup-hook.drv»;
  hostHost = «derivation /nix/store/49f53njia6smwjqm4vd1225jndyzyq5x-waf-setup-hook.drv»;
  hostTarget = «derivation /nix/store/49f53njia6smwjqm4vd1225jndyzyq5x-waf-setup-hook.drv»;
  override = { ... };
  overrideDerivation = «lambda overrideDerivation @ /nixpkgs/lib/customisation.nix:203:32»;
}
```

something like your change with the buildPackages here is still necessary, but after that setting `glycinVendorHook = glycin.patchVendorHook` in all-packages.nix & porting the users over to it would guard against similar issues we're likely to otherwise encounter down the road.
