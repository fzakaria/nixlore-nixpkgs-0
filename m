From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: fix cross-compilation from darwin
Date: Sun, 04 Jan 2026 09:05:09 +0000
Message-ID: <461685.c3707888909@nixpkgs.nixlore.dev>
In-Reply-To: <461685@nixpkgs.nixlore.dev>
References: <461685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461685#issuecomment-3707888909
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I really appreciate you taking the time to review this, despite the lack of a darwin machine.

I fixed the remaining issues, and also completely removed the use of `buildPackages` for consistency. 

I tested the following builds from darwin (rebased on `nixos-unstable` to avoid bootstrapping stdenv):

aarch64-darwin -> aarch64-linux:
```
nix build -f . pkgsCross.aarch64-multiplatform.libcap --print-out-paths
/nix/store/716vdjn9f4i06ci9wydy0xz2kzrqy4dj-libcap-aarch64-unknown-linux-gnu-2.77-man
/nix/store/004cppqaplh6xk8icj1sqj97yg34swwp-libcap-aarch64-unknown-linux-gnu-2.77
```

aarch64-linux:
```
nix build -f . libcap --system aarch64-linux --print-out-paths
/nix/store/r16l8axnddfxh0qd6wbfddfb60yp398f-libcap-2.77-man
/nix/store/g1naz21b7554c85f6i9rcvigcnn19q71-libcap-2.77
```

aarch64-linux -> x86_64-linux:
```
nix build -f . pkgsCross.gnu64.libcap --system aarch64-linux --print-out-paths
/nix/store/w4i8zhr3rfa9lgr7c0sksv78b67hch5x-libcap-x86_64-unknown-linux-gnu-2.77-man
/nix/store/pbgswdvc4bm9f54qwawzjq3fi11sqzd6-libcap-x86_64-unknown-linux-gnu-2.77
```
