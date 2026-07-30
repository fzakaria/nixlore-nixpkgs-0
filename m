From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_ng: support building python bindings
Date: Thu, 30 Jul 2026 19:05:08 +0000
Message-ID: <546283.c5135118615@nixpkgs.nixlore.dev>
In-Reply-To: <546283@nixpkgs.nixlore.dev>
References: <546283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546283#issuecomment-5135118615
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `pypy3Packages.libcap_ng.tests` eval for you in `staging`? It fails for me as:

```
$ nix-instantiate -A pypy3Packages.libcap_ng.tests
error:
       … while evaluating the attribute 'python'
         at pkgs/by-name/li/libcap_ng/package.nix:69:7:
           68|       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
           69|       python = python3Packages.libcap_ng;
             |       ^
           70|     };

       error: attribute 'libcap_ng' missing
       at pkgs/by-name/li/libcap_ng/package.nix:69:16:
           68|       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
           69|       python = python3Packages.libcap_ng;
             |                ^
           70|     };
```
