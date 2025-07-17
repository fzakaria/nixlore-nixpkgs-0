From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: update for rust 1.88.0
Date: Thu, 17 Jul 2025 13:12:13 +0000
Message-ID: <425811.c3084025441@nixpkgs.nixlore.dev>
In-Reply-To: <425811@nixpkgs.nixlore.dev>
References: <425811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425811#issuecomment-3084025441
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, after doing `nix flake update` and trying to rebuild my configuration, I'm getting an error:
```rust
error[E0599]: no method named `select_unpredictable` found for type `bool` in the current scope
  --> crates/simd/src/rotate.rs:40:60
   |
40 |                 slice[i][j] ^= ((bits[i] & (1 << j)) != 0).select_unpredictable(0x80000000, 0);
   |                                                            ^^^^^^^^^^^^^^^^^^^^ method not found in `bool`

error[E0599]: no method named `select_unpredictable` found for type `bool` in the current scope
  --> crates/simd/src/rotate.rs:44:57
   |
44 |             remainder[j] ^= ((bits[n] & (1 << j)) != 0).select_unpredictable(0x80000000, 0);
   |                                                         ^^^^^^^^^^^^^^^^^^^^ method not found in `bool`

For more information about this error, try `rustc --explain E0599`.
warning: `simd` (lib) generated 2 warnings
error: could not compile `simd` (lib) due to 2 previous errors; 2 warnings emitted
warning: build failed, waiting for other jobs to finish...
```
The only difference in my setup is that I'm using PostgreSQL from the stable Nixpkgs (25.05), while VectorChord is from the unstable channel, as it's not yet available in the stable release. But I don't think that this is related to this error.
