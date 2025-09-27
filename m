From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: pullImage of nixos/nix 2.28.5 or later fails with "not allowed to refer to other store paths"
Date: Sat, 27 Sep 2025 09:50:11 +0000
Message-ID: <445481.c3341458089@nixpkgs.nixlore.dev>
In-Reply-To: <445481@nixpkgs.nixlore.dev>
References: <445481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445481#issuecomment-3341458089
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose doing this would be a reliable solution:

```
(pkgs.dockerTools.pullImage {
  imageName = "nixos/nix";
  imageDigest = "sha256:e2bff159b88c242722022a273d3832a4392f01dba35b796204d852b89042526e";
  sha256 = "sha256-RCmQLIm3ZeJQQWt5eUvsjohW/wrsFPTvibzx8e2OyE0=";
  finalImageTag = "2.28.5";
  finalImageName = "nix";
}).overrideAttrs
  {
    __structuredAttrs = true;
    unsafeDiscardReferences.out = true;
  }
```

It's safe to discard references, since the image is self-contained.
