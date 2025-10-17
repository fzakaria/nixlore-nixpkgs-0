From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tic-80 (CMake 4 error)
Date: Fri, 17 Oct 2025 19:26:59 +0000
Message-ID: <452776.c3416819581@nixpkgs.nixlore.dev>
In-Reply-To: <452776@nixpkgs.nixlore.dev>
References: <452776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452776#issuecomment-3416819581
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding
```bash
substituteInPlace vendor/zip/CMakeLists.txt --replace-fail \
    'cmake_minimum_required(VERSION 3.4)' \
    'cmake_minimum_required(VERSION 3.10)'
```
to `postPatch` seems to be enough to get it to build again. Alternately, updating the entire `zip` library to v0.3.5 also works:
```nix
postUnpack = ''
    pushd "$sourceRoot"/vendor
    rm -r zip
    unpackFile ${self.fetchFromGitHub {
        name = "zip";
        owner = "kuba--";
        repo = "zip";
        tag = "v0.3.5";
        hash = "sha256-wNkIYuwwXo7v3vNaOnRZt1tcd0RGjDvCUqDGdvJzVdo=";
    }}
    popd
'';
```

I've reported the latter on the upstream issue.
