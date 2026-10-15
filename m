From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qxmpp: 1.16.1 -> 1.17.0
Date: Thu, 15 Oct 2026 17:46:17 +0000
Message-ID: <574537.patch.e2a1e75dc6ea@nixpkgs.nixlore.dev>
In-Reply-To: <574537@nixpkgs.nixlore.dev>
References: <574537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574537/commits/e2a1e75dc6ea75eb8108d985f6f45c1971e0bba7
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qx/qxmpp/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qx/qxmpp/package.nix b/pkgs/by-name/qx/qxmpp/package.nix
index dd04353ae4b0..4ad29e8f7794 100644
--- a/pkgs/by-name/qx/qxmpp/package.nix
+++ b/pkgs/by-name/qx/qxmpp/package.nix
@@ -11,18 +11,19 @@
   withOmemo ? true,
   libomemo-c,
   withEncryption ? true,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qxmpp";
-  version = "1.16.1";
+  version = "1.17.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "libraries";
     repo = "qxmpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JuGSLi0oqlUTbJnjlqd9qo0Dk2yCY1hfryQy0CuEjLo=";
+    hash = "sha256-ahuOGVofKI3u35BgplHBI7xXnZYGWFR0PQwxE5Gqi5Q=";
   };
 
   nativeBuildInputs = [
@@ -59,10 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   nativeCheckInputs = [ ctestCheckHook ];
   disabledTests = [
-    "tst_QXmppIceConnection"
-    "tst_QXmppTransferManager"
+    "tst_IceConnection"
+    "tst_FileSharing"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Cross-platform C++ XMPP client and server library";
     changelog = "https://invent.kde.org/libraries/qxmpp/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
