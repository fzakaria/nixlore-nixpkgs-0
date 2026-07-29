From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Wed, 29 Jul 2026 20:54:47 +0000
Message-ID: <514753.c5123280743@nixpkgs.nixlore.dev>
In-Reply-To: <514753@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#issuecomment-5123280743
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure of `vscode-extensions.databricks.databricks` on `aarch64-linux` was caused by FOD hash mismatch with latest change in #542630:
https://github.com/n0099/nixpkgs-review-gha/actions/runs/30480801261/job/90674152403#step:6:2322
```
  databricks-databricks.vsix> trying https://databricks.gallery.vsassets.io/_apis/public/gallery/publisher/databricks/extension/databricks/2.12.3/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
```

https://github.com/n0099/nixpkgs-review-gha/actions/runs/30480801261/job/90674152403#step:6:2610
```
 error: hash mismatch in fixed-output derivation '/nix/store/s5hldzhzq209hqw0s8blnn65gafv0czy-databricks-databricks.vsix.drv':
           specified: sha256-/hFBw6STQG4zycS44em1DlaQSpKGP4w7YlH+fu/cHlA=
              got:    sha256-0NR1lVDOm8uJ1PhbagmaS/TUTh6lbNsif6GBbfeLNWA=
```

On my `x86_64-linux` machine this url serve the same file:
```sh
$ nix store prefetch-file https://databricks.gallery.vsassets.io/_apis/public/gallery/publisher/databricks/extension/databricks/2.12.3/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
Downloaded 'https://databricks.gallery.vsassets.io/_apis/public/gallery/publisher/databricks/extension/databricks/2.12.3/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage' to '/nix/store/6mh5l52difr3hsqy7jp1apywrkqa9hrm-Microsoft.VisualStudio.Services.VSIXPackage' (hash 'sha256-/hFBw6STQG4zycS44em1DlaQSpKGP4w7YlH+fu/cHlA=').
```

Seems caused by the same reason in #477368 as https://github.com/mjmirza/Download-VSIX-From-Visual-Studio-Market-Place/ gives me multiple vsix url from another domain for each arch with different hash:
```sh
$ nix store prefetch-file https://marketplace.visualstudio.com/_apis/public/gallery/publishers/databricks/vsextensions/databricks/2.12.3/vspackage?targetPlatform=linux-arm64
Downloaded 'https://marketplace.visualstudio.com/_apis/public/gallery/publishers/databricks/vsextensions/databricks/2.12.3/vspackage?targetPlatform=linux-arm64' to '/nix/store/0yl0fy1xnlx7wba02hyj5z0rgz6r6304-vspackage' (hash 'sha256-tzrqyUhMFn1D5QOP6dn59CSG8SpCxAK3xeZvWxR4o8w=').

$ nix store prefetch-file https://marketplace.visualstudio.com/_apis/public/gallery/publishers/databricks/vsextensions/databricks/2.12.3/vspackage?targetPlatform=linux-x64
Downloaded 'https://marketplace.visualstudio.com/_apis/public/gallery/publishers/databricks/vsextensions/databricks/2.12.3/vspackage?targetPlatform=linux-x64' to '/nix/store/sza0af2zpwh1k7d4awsrnb4fkhm8nr53-vspackage' (hash 'sha256-PrWShS0g3AzFYh0Tlyjk8QmAHmZKCG+iL5X6LygPSYE=').
```
