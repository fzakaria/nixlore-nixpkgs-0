From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macfuse-stubs: 4.8.0 -> 5.1.3
Date: Fri, 28 Nov 2025 03:15:16 +0000
Message-ID: <458276.c3587783210@nixpkgs.nixlore.dev>
In-Reply-To: <458276@nixpkgs.nixlore.dev>
References: <458276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458276#issuecomment-3587783210
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should change `fuse3` in `all-packages.nix` to:

``` nix
fuse3 = lowPrio (if stdenv.hostPlatform.isDarwin then macfuse-stubs.override { isFuse3 = true; } else fusePackages.fuse_3);
```

and drop per app fuse3 override, as we already did that for `fuse2`:

https://github.com/NixOS/nixpkgs/blob/c18ccc44c0bccdc1a6ff12b893f1598bfff7bc70/pkgs/top-level/all-packages.nix#L9850-L9852
