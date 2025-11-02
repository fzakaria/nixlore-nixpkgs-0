From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.cypari2: 2.2.2 -> 2.2.4
Date: Sun, 02 Nov 2025 19:00:32 +0000
Message-ID: <457799.c3478191474@nixpkgs.nixlore.dev>
In-Reply-To: <457799@nixpkgs.nixlore.dev>
References: <457799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457799#issuecomment-3478191474
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds, but Cython code using cypari2 (e.g., in Sage) no longer gets compiled with `-lpari`, leading to undefined symbols errors at runtime. cypari2 recently migrated to meson and added a pkg-config file, and it doesn't include `-lpari` in the flags, so the current behavior makes sense. Sage 10.7 expects `-lpari` to be part of a distutils directive in `cypari2/paridecl.pxd`, and this got removed in the cypari2 meson migration.

I added a hack to keep cypari2 working in a distutils context (essentially reverting https://github.com/sagemath/cypari2/commit/c44f72719ff366e58fe2f514687a58771bfbb691). A possibly-better option would be to patch `cypari2.pc` to add  `-lpari` explicitly. But we can also wait for the upstream fix at https://github.com/sagemath/sage/pull/40844 (see also https://groups.google.com/g/cython-users/c/HmM8AQ032dM) to reach Sage 10.8 and let this PR wait a bit. I don't know how long it will take to update Nixpkgs to Sage 10.8 (they changed build systems and that's always a bit painful).
