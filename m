From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: fix enableFakechroot
Date: Tue, 26 Aug 2025 18:34:35 +0000
Message-ID: <429601.c3225285437@nixpkgs.nixlore.dev>
In-Reply-To: <429601@nixpkgs.nixlore.dev>
References: <429601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429601#issuecomment-3225285437
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juliusrickert The procedure was quite painful as it was changes in the generic-builder. I explained it here:
https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3106656222

I had to drill down to the code ([`customisationLayer`](https://github.com/terlar/nixpkgs/blob/6ccf14ba235944f96f67e252812d59ef1fb15e38/pkgs/build-support/docker/default.nix#L1060)) that was throwing the error, as otherwise I had to rebuild 1000s of packages.

```
builtins.elemAt (pkgs.dockerTools.streamLayeredImage {
  name = "debug-stream-layered-image";
  enableFakechroot = true;
  fakeRootCommands = ''
    echo Is it working?
  '';
}).conf.layersJsonFile.exclude_paths 1
```

Even with this I had to rebuild a few 100 packages, so it took a few hours to bisect.
