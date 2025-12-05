From: "HarryPeach" <HarryPeach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 28.5.1 -> 29.1.1
Date: Fri, 05 Dec 2025 14:41:26 +0000
Message-ID: <458995.c3617200690@nixpkgs.nixlore.dev>
In-Reply-To: <458995@nixpkgs.nixlore.dev>
References: <458995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458995#issuecomment-3617200690
X-GitHub-Login: HarryPeach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest `docker_29` chunk should be:
```nix
  docker_29 =
    let
      version = "29.1.2";
    in
    callPackage dockerGen {
      inherit version;
      cliRev = "v${version}";
      cliHash = "sha256-dmoCHxXOYalJCaqq32MdsAEJ+xq0aH/8fOpJHVnBxxU=";
      mobyRev = "docker-v${version}";
      mobyHash = "sha256-SRMaPAdg2nlWuKKQILZEGHZO6TGLh2Ci1UIWqcyo6IM=";
      runcRev = "v1.3.4";
      runcHash = "sha256-1IfY08sBoDpbLrwz1AKBRSTuCZyOgQzYPHTDUI6fOZ8=";
      containerdRev = "v2.2.0";
      containerdHash = "sha256-LXBGA03FTrrbxlH+DxPBFtp3/AYQf096YE2rpe6A+WM=";
      tiniRev = "369448a167e8b3da4ca5bca0b3307500c3371828";
      tiniHash = "sha256-jCBNfoJAjmcTJBx08kHs+FmbaU82CbQcf0IVjd56Nuw=";
    };
```

From some testing it will also need `nftables` in `lib.makeBinPath` and `buildInputs` as well as:

Replacing 
```bash
ln -s ${docker-containerd}/bin/containerd-shim $out/libexec/docker/containerd-shim
```

with 

```bash
ln -s ${docker-containerd}/bin/containerd-shim-runc-v2 $out/libexec/docker/containerd-shim-runc-v2
```

and removing references to `hack/with-go-mod.sh`
