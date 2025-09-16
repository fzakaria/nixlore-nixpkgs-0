From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-snapshotter: 0.2.1 -> 0.3.0
Date: Tue, 16 Sep 2025 20:16:48 +0000
Message-ID: <435744.c3300217504@nixpkgs.nixlore.dev>
In-Reply-To: <435744@nixpkgs.nixlore.dev>
References: <435744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435744#issuecomment-3300217504
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BIsect says 68a0b569d8034be69b2f382dbf3580e306a66b75 `nix-snapshotter: 0.2.1 -> 0.3.0` broke `nix-snapshotter.buildImage` eval as:

```
$ nix eval --impure --expr 'with import ./. {}; nix-snapshotter.buildImage'
error:
       … while evaluating the attribute 'buildImage'
         at pkgs/by-name/ni/nix-snapshotter/package.nix:25:46:
           24|   vendorHash = "sha256-mWMkDALQ3QvDxgw1Nf0bgWYqeOFDUYKg3UNurNJdD9I=";
           25|   passthru = { inherit (nix-snapshotter-lib) buildImage; };
             |                                              ^
           26|

       … while calling the 'abort' builtin
         at lib/customisation.nix:322:7:
          321|     else
          322|       abort "lib.customisation.callPackageWith: ${error}";
             |       ^
          323|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "globset" at /nix/store/ga3ifhrg7cgg95cqw7libig1qziwwbwj-source/package.nix:4'
```
