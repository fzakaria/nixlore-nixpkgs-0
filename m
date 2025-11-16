From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sun, 16 Nov 2025 21:43:16 +0000
Message-ID: <460095.c3539393348@nixpkgs.nixlore.dev>
In-Reply-To: <460095@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#issuecomment-3539393348
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, there's a blocker here that I just can't seem to surmount and I'm giving up because this was just a fun side quest for me. Anyone else is free to continue this work. The issue is this:

`pg_search` uses various Lindera dictionaries (Chinese, Korean, and Japanese). The respective crates for those dictionaries pull in tarballs at build time in `build.rs` files that look like this: https://github.com/lindera/lindera/blob/main/lindera-cc-cedict/build.rs. Pulling in random tarballs from the web is, of course, not permitted in the Nix sandbox. In order to get around this, I examined [this fetching logic](https://github.com/lindera/lindera/blob/main/lindera-dictionary/src/assets.rs) in the `lindera-dictionary` crate to see if I could avoid fetching those. I _thought_ I could avoid that by `fetchurl`-ing the relevant dictionaries into a Lindera cache directory in the `preConfigure` phase. But try as I might, those `lindera-*` crates just cannot seem to find the right files.

Again, if anyone would like to try, please feel more than free to use anything available in this PR.
