From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/28] cargo: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:37 +0000
Message-ID: <568700.patch.6c144696185d@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/6c144696185d352def85eed52b0546c5fefb9949
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/cargo.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 64aa7d9cffd2..a83d17e76aa1 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -130,5 +130,11 @@ rustPlatform.buildRustPackage.override
       platforms = lib.platforms.unix;
       # https://github.com/alexcrichton/nghttp2-rs/issues/2
       broken = stdenv.hostPlatform.isx86 && stdenv.buildPlatform != stdenv.hostPlatform;
+      identifiers.cpeParts = {
+        vendor = "rust-lang";
+        product = "cargo";
+        inherit (rustc.unwrapped) version;
+        update = "*";
+      };
     };
   }
