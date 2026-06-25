From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add zstd flavored nixexprs tarballs
Date: Thu, 25 Jun 2026 15:52:12 +0000
Message-ID: <535272.rc3475760385@nixpkgs.nixlore.dev>
In-Reply-To: <535272.patch.54dc8286f92e@nixpkgs.nixlore.dev>
References: <535272@nixpkgs.nixlore.dev> <535272.patch.54dc8286f92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535272#discussion_r3475760385
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-channel.nix b/nixos/lib/make-channel.nix
> @@ -32,6 +35,32 @@ pkgs.releaseTools.makeSourceTarball {
>      NIX_STATE_DIR=$TMPDIR nix-env -f ../$releaseName/default.nix -qaP --meta --show-trace --xml \* > /dev/null
>      cd ..
>      chmod -R u+w $releaseName
> -    tar cfJ $out/tarballs/$releaseName.tar.xz $releaseName
> +    XZ_OPT="-T0" tar \

The use of `-T0` will ignore whatever value is specified by e.g. `--cores`:

```suggestion
    XZ_OPT="-T$NIX_BUILD_CORES" tar \
```
