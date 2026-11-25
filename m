From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: force common system libs
Date: Wed, 25 Nov 2026 16:27:17 +0000
Message-ID: <592823.c7168006899@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823#issuecomment-7168006899
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the findings so far downloading and grepping through all the go mods we use in nixpkgs:

- https://github.com/kluctl/go-embed-python vendored python and pip via python-build-standalone
- https://github.com/pganalyze/pg_query_go/tree/main/parser/include/postgres an entire vendored postgres
- https://github.com/ethereum/go-ethereum/tree/master/crypto/secp256k1/libsecp256k1 vendored secp256k1 (crypto library for EC)
- https://github.com/jcmturner/gokrb5-test/tree/master/testenv/docker/krb5kdc-older vendored docker images as .tar.gz
- https://git.openprivacy.ca/openprivacy/go-sqlcipher/src/branch/main/sqlite3.c vendored sqlite 3.50.4 (potentially also includes an openssl and more)
- https://github.com/valyala/gozstd/tree/master/zstd vendored zstd
- https://github.com/ianlancetaylor/cgosymbolizer effectively a vendored libbacktrace
- https://github.com/aquasecurity/libbpfgo supports both static and dynamic linking to libbpf
- https://github.com/ncruces/go-sqlite3-wasm machine translation from C->wasm->Go of sqlite
- https://github.com/gonum/gonum/tree/master/mathext/internal/amos/amoslib vendored fortran stuff? Not sure, i don't know enough fortran, but looks weird

Not sure what needs to happen to clean these up, but it makes sense to keep track of these at least
