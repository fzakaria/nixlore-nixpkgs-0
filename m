From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] cargoSetupHook: allow binary blobs in vendor dir
Date: Wed, 02 Dec 2026 11:33:48 +0000
Message-ID: <596565.patch.4bf130eecffc@nixpkgs.nixlore.dev>
In-Reply-To: <596565@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565/commits/4bf130eecffce52008bd98031fff9e2bf9e51fe2
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/cargo-setup-hook.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 6cafeef0e3d1..4e99a78aad47 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -166,6 +166,13 @@ if [ -z "${dontCargoSetupPostUnpack-}" ]; then
   postUnpackHooks+=(cargoSetupPostUnpackHook)
 fi
 
-if [ -z ${cargoVendorDir-} ]; then
+if [ -n "${cargoVendorDir-}" ]; then
+  allowBinaryBlobPaths=(
+    "${cargoVendorDir}"
+    "${allowBinaryBlobPaths[@]}"
+  )
+fi
+
+if [ -z "${cargoVendorDir-}" ]; then
   postPatchHooks+=(cargoSetupPostPatchHook)
 fi
