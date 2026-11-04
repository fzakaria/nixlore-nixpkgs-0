From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: fix build with rustc 1.99
Date: Wed, 04 Nov 2026 20:59:24 +0000
Message-ID: <582164.rc4473261030@nixpkgs.nixlore.dev>
In-Reply-To: <582164.patch.5c4fae129e4b@nixpkgs.nixlore.dev>
References: <582164@nixpkgs.nixlore.dev> <582164.patch.5c4fae129e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582164#discussion_r4473261030
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/influxdb/package.nix b/pkgs/by-name/in/influxdb/package.nix

```suggestion
    # the `strict` feature, which is enabled by default, makes warnings fatal.
    # this often causes build failures when new compiler versions are released.
    buildNoDefaultFeatures = true;
    buildFeatures = [ "cffi" ];
```
(github ate my comment again, this is supposed to be a comment on the whole `postPatch` section.)

instead of this patching, how about we just use the builtin feature that upstream offers to disable this?

up to you, if not im still happy to merge as-is. im just looking for the lowest maintenance / most supported solution that we have.
