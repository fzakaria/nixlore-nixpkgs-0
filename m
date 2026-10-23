From: "Kira Sokolova" <Kyra256@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides: aws-lc-sys: link aws-lc via pkg-config
Date: Fri, 23 Oct 2026 06:10:03 +0000
Message-ID: <577681.patch.9a0649ceaef8@nixpkgs.nixlore.dev>
In-Reply-To: <577681@nixpkgs.nixlore.dev>
References: <577681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577681/commits/9a0649ceaef8124dac92057434a782b2f1a766f8
X-GitHub-Login: kirasok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `aws-lc-sys` [supports][3] discovering system library via `pkg-config`
  since v0.42.0
- Sets env variable [`AWS_LC_SYS_USE_SYSTEM`][1] to `1` to require `aws-lc-sys` to be build
with system library
- Latest `aws-lc-sys` requires `aws-lc` to be [at least v5.7.0][2]. Version in nixpkgs
  is v5.11.0
- Solves some of [#570938][4] issue

[1]: https://github.com/aws/aws-lc-rs/tree/aws-lc-sys/v0.46.0/aws-lc-sys#:~:text=Use%20AWS%5FLC%5FSYS%5FUSE%5FSYSTEM%20to%20control
[2]: https://github.com/aws/aws-lc-rs/tree/aws-lc-sys/v0.46.0/aws-lc-sys#version-compatibility
[3]: https://github.com/aws/aws-lc-rs/tree/aws-lc-sys/v0.46.0/aws-lc-sys#version-compatibility:~:text=pkg%2Dconfig%20%28Unix%20only%29%20%E2%80%94%20probes
[4]: https://github.com/NixOS/nixpkgs/issues/570938
---
 .../rust/default-crate-overrides.nix          | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index c05eda18e983..bd7f36d12a48 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -5,6 +5,7 @@
   atk,
   autoconf,
   automake,
+  aws-lc,
   cairo,
   capnproto,
   clang,
@@ -55,11 +56,20 @@
     buildInputs = [ alsa-lib ];
   };
 
-  # Force using the cmake backend. At least on Darwin, the build else gets confused and fails.
-  aws-lc-sys = prev: {
-    nativeBuildInputs = [ cmake ];
-    env.AWS_LC_SYS_CMAKE_BUILDER = 1;
-  };
+  aws-lc-sys =
+    attrs:
+    if lib.versionAtLeast attrs.version "0.42.0" then
+      {
+        nativeBuildInputs = [ pkg-config ];
+        buildInputs = [ aws-lc ];
+        env.AWS_LC_SYS_USE_SYSTEM = 1;
+      }
+    else
+      {
+        # Force using the cmake backend. At least on Darwin, the build else gets confused and fails.
+        nativeBuildInputs = [ cmake ];
+        env.AWS_LC_SYS_CMAKE_BUILDER = 1;
+      };
 
   cairo-rs = attrs: {
     buildInputs = [ cairo ];
