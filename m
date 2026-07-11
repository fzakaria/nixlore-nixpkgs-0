From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snouty: add work-around to hardcoded Debian cross toolchain name
Date: Sat, 11 Jul 2026 18:54:49 +0000
Message-ID: <540824.patch.3fbfd60550d2@nixpkgs.nixlore.dev>
In-Reply-To: <540824@nixpkgs.nixlore.dev>
References: <540824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540824/commits/3fbfd60550d2b9fd5160f352f5d48d90a8523527
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snouty/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
index 2f9609b9b534..53b112db093e 100644
--- a/pkgs/by-name/sn/snouty/package.nix
+++ b/pkgs/by-name/sn/snouty/package.nix
@@ -35,6 +35,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.OPENSSL_NO_VENDOR = true;
 
+  # error: linker `aarch64-linux-gnu-gcc` not found
+  # Remove this when upgrading to a version that has upstream's commit d033f07474937ddf83bad0122193302375106689 applied.
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
   postInstall = ''
     installShellCompletion \
       $releaseDir/build/snouty-*/out/snouty.{bash,fish} \
