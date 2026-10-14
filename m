From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: fix building crubit against rust 1.99
Date: Wed, 14 Oct 2026 02:13:59 +0000
Message-ID: <573848.patch.1614992b0c12@nixpkgs.nixlore.dev>
In-Reply-To: <573848@nixpkgs.nixlore.dev>
References: <573848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573848/commits/1614992b0c123ec92afa98d2f3edd9762ba3f6eb
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/348662199/step/1/log

Co-authored-by: whispers <whispersofthedawn@duck.com>
---
 .../networking/browsers/chromium/common.nix    | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 7a0a48a5c3df..c8f09a9262cc 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -233,6 +233,24 @@ let
 
     inherit (_crubit) cargoHash;
 
+    patches = [
+      (fetchpatch {
+        # needed for patch below
+        name = "partial-rustfmt.patch";
+        # https://github.com/google/crubit/pull/2151
+        url = "https://github.com/google/crubit/commit/3ed0fa613223e09172e22363953f6587fe5d8bb7.patch";
+        includes = [ "cc_bindings_from_rs/rustversion_impl.rs" ];
+        hash = "sha256-+JMYo6ujPF4lQNUUAXwV6D2A4Ss39y8fh+V9lv8BZ2I=";
+      })
+
+      (fetchpatch {
+        name = "fix-rust-1.99-compat.patch";
+        # https://github.com/google/crubit/pull/2204
+        url = "https://github.com/google/crubit/commit/943b515b25ca3868050b3ea3410b0b979ccc28a2.patch";
+        hash = "sha256-pgoAX+pjliRM230w2GS07hbrR2USe5heQP4ETjiacrA=";
+      })
+    ];
+
     buildInputs = [
       buildPackages.rustc.llvmPackages.llvm
     ];
