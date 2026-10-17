From: "Mix" <32300164+mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bear: mitigate test timeouts and fix Darwin installation
Date: Sat, 17 Oct 2026 09:55:29 +0000
Message-ID: <575198.patch.200ade3297c7@nixpkgs.nixlore.dev>
In-Reply-To: <575198@nixpkgs.nixlore.dev>
References: <575198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575198/commits/200ade3297c7b2911ffc6b5d7f737db0e8a519e8
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run the integration tests serially on all platforms to reduce contention
around their fixed startup deadlines. On aarch64-darwin, parallel runs
fail five tests while the unmodified suite passes all 193 tests with one
thread. Keep every test, assertion, timeout, and diagnostic enabled.

Install the preload library using the host platform's shared-library
extension so Darwin installs libexec.dylib instead of looking for
libexec.so.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/be/bear/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
index 8d4cfbc66fd4..2852c1666fd6 100644
--- a/pkgs/by-name/be/bear/package.nix
+++ b/pkgs/by-name/be/bear/package.nix
@@ -31,11 +31,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # error-only, hiding warnings the tests assert on.
   env.RUST_LOG = "info";
 
+  # Run tests serially to reduce contention around their fixed startup deadlines.
+  dontUseCargoParallelTests = true;
+
   postInstall = ''
     install -d $out/libexec/bear/bin $out/libexec/bear/lib
     mv $out/bin/bear-driver $out/libexec/bear/bin/
     mv $out/bin/bear-wrapper $out/libexec/bear/bin/
-    mv $out/lib/libexec.so $out/libexec/bear/lib/
+    mv $out/lib/libexec${stdenv.hostPlatform.extensions.sharedLibrary} $out/libexec/bear/lib/
 
     makeWrapper $out/libexec/bear/bin/bear-driver $out/bin/bear
 
