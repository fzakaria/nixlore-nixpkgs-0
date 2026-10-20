From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/release-notes: document dotenvx 2.38.0 BC
Date: Tue, 20 Oct 2026 06:04:47 +0000
Message-ID: <576255.patch.01ace71fa9cb@nixpkgs.nixlore.dev>
In-Reply-To: <576255@nixpkgs.nixlore.dev>
References: <576255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576255/commits/01ace71fa9cbfc9308694f72829f7e6201c5e320
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.34.0 removes lock up and lock down, so passphrase-wrapped keys have to be unwrapped on 2.33.0 before upgrading. 2.38.0 writes newly created private keys to .env.keys when the run is non-interactive.

https://github.com/dotenvx/dotenvx/pull/1008
https://github.com/dotenvx/dotenvx/pull/1028

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 doc/release-notes/rl-2611.section.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 333747d6a40d..da44f6d7ed70 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -108,6 +108,12 @@
 
 - `hurl` has been updated to `8.x.x` which has some breaking changes. See [upstream changelog](https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.0) for details.
 
+- `dotenvx` has been updated from 2.33.0 to 2.38.0.
+  - `lock up` and `lock down` have been removed. Passphrase-wrapped private keys stored as `locked:<public key>:<payload>` must be unwrapped with `lock down` on 2.33.0 before upgrading.
+  - A new private key is written to `.env.keys` when `CI` is set, `--no-create` is passed, or stdin or stderr is not a terminal. Keys already stored in `.env.keys`, the OS secret store, Armor, 1Password, or Bitwarden are still resolved.
+
+  See [dotenvx#1008](https://github.com/dotenvx/dotenvx/pull/1008) and [dotenvx#1028](https://github.com/dotenvx/dotenvx/pull/1028).
+
 - The existing `wasm32-wasi` target has become `wasm32-wasip1` and `pkgsCross.wasi32` has become `pkgsCross.wasm32-wasip1`, aligning with LLVM's nomenclature. Aliases are in place and old forms will continue to be parsed but there might be some breakage if you're relying on the exact form of these (e.g., in sysroot paths).
 
 - `sing-box` has been updated to 1.14.0, which has removed some deprecated options.  See [upstream documentation](https://sing-box.sagernet.org/migration/) for details and migration options.
