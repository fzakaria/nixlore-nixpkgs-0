From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmd: init at 0-unstable-2026-01-28
Date: Thu, 12 Mar 2026 14:36:02 +0000
Message-ID: <484930.c4047261638@nixpkgs.nixlore.dev>
In-Reply-To: <484930@nixpkgs.nixlore.dev>
References: <484930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484930#issuecomment-4047261638
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After changing the hash `sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=` it built fine for me. I was able to add my note files to a collection with `qmd collection add`.

But then `qmd embed` errored with: 

```
Chunking 737 documents by token count...
[node-llama-cpp] The prebuilt binaries cannot be used in this Linux distro, as `glibc` is not detected
[node-llama-cpp] Failed to build llama.cpp with no GPU support. Error: EROFS: read-only file system, mkdir '/nix/store/pvl7x3am9ag0cy1ivlza78l989nz7xam-qmd-node_modules-0-unstable-2026-01-28/node_modules/node-llama-cpp/llama/localBuilds'
    path: "/nix/store/pvl7x3am9ag0cy1ivlza78l989nz7xam-qmd-node_modules-0-unstable-2026-01-28/node_modules/node-llama-cpp/llama/localBuilds",
 syscall: "mkdir",
   errno: -30,
    code: "EROFS"


EROFS: read-only file system, mkdir '/nix/store/pvl7x3am9ag0cy1ivlza78l989nz7xam-qmd-node_modules-0-unstable-2026-01-28/node_modules/node-llama-cpp/llama/localBuilds'
    path: "/nix/store/pvl7x3am9ag0cy1ivlza78l989nz7xam-qmd-node_modules-0-unstable-2026-01-28/node_modules/node-llama-cpp/llama/localBuilds",
 syscall: "mkdir",
   errno: -30,
    code: "EROFS"


Bun v1.3.10 (Linux x64)
```
