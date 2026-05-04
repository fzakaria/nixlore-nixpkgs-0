From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon: 1.41.8 -> 2.2.3
Date: Mon, 04 May 2026 12:22:28 +0000
Message-ID: <516487.patch.84562da49f62@nixpkgs.nixlore.dev>
In-Reply-To: <516487@nixpkgs.nixlore.dev>
References: <516487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516487/commits/84562da49f622e3403656a7feb5777bb3f5dd00c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moon/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index 42d00115174e..2420ebbfa9a4 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   openssl,
+  protobuf,
   pkg-config,
   versionCheckHook,
   nix-update-script,
@@ -14,24 +15,26 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moon";
-  version = "1.41.8";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = "moon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KPK1XE18A8vh5FlGIPizxWmEVPkJHcy6fvtFsOQlhok=";
+    hash = "sha256-DLZ4JNz3NlcZtlEn6kHYRym85lxLQ7TsQAhisrjqk98=";
   };
 
-  cargoHash = "sha256-U3Hq5zy1dvG/sJA08bBi2mwMbTP2E5LLIpx0rMq2U1A=";
+  cargoHash = "sha256-vWsUThZUzDD+K83DIou4xIsiSVp9FRm6dl8QrYD26Oc=";
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
     OPENSSL_NO_VENDOR = 1;
+    PROTOC = lib.getExe protobuf;
   };
 
   buildInputs = [ openssl ];
   nativeBuildInputs = [
+    protobuf
     pkg-config
     installShellFiles
     writableTmpDirAsHomeHook
