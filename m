From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 19:14:18 +0000
Message-ID: <537075.c4847111994@nixpkgs.nixlore.dev>
In-Reply-To: <537075@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#issuecomment-4847111994
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build --attr pkgs.libssh2` says that there's an infinite recursion libssh2 → autoconf → gnum4 → m4 → curl → libssh2, but I thought I'd broken that link:

```
          libssh2 =
            let
              fetchurl = stdenv.fetchurlBoot;
              m4 = m4.override { inherit fetchurl; };
              autoconf = autoconf.override { inherit fetchurl m4; };
              automake = automake.override { inherit autoconf fetchurl; };
            in
            buildPackages.libssh2.override {
              inherit
                autoconf
                automake
                fetchurl
                openssl
                zlib
                ;
            };
```

Is there some way to check what the actual dependency cycle looks like?
