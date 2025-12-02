From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] prefetch-npm-deps: Enable full LTO
Date: Tue, 02 Dec 2025 15:30:12 +0000
Message-ID: <467166.patch.22526da87d13@nixpkgs.nixlore.dev>
In-Reply-To: <467166@nixpkgs.nixlore.dev>
References: <467166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467166/commits/22526da87d13b9df2e6134e3622c847206ab0d60
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/prefetch-npm-deps/Cargo.toml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/Cargo.toml b/pkgs/build-support/node/prefetch-npm-deps/Cargo.toml
index 39ee48ce9f6e..d5f789d3eed9 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/Cargo.toml
+++ b/pkgs/build-support/node/prefetch-npm-deps/Cargo.toml
@@ -22,3 +22,8 @@ sha2 = "0.10.8"
 tempfile = "3.10.1"
 url = { version = "2.5.0", features = ["serde"] }
 walkdir = "2.5.0"
+
+[profile.release]
+codegen-units = 1
+lto = true
+opt-level = 3
