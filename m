From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.etesync: fix compatibility with Peewee 4
Date: Thu, 19 Nov 2026 10:23:26 +0000
Message-ID: <590324.patch.434642c30efa@nixpkgs.nixlore.dev>
In-Reply-To: <590324@nixpkgs.nixlore.dev>
References: <590324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590324/commits/434642c30efafac7534b396e9a9f2f746a77fa64
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/etesync/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/etesync/default.nix b/pkgs/development/python-modules/etesync/default.nix
index 86bf22622bb7..314b6c9fb326 100644
--- a/pkgs/development/python-modules/etesync/default.nix
+++ b/pkgs/development/python-modules/etesync/default.nix
@@ -34,6 +34,13 @@ buildPythonPackage rec {
     hash = "sha256-8g9+mSLueJxLcTeWduv+ZWtnWRP+Uk8u5yLhue9OUZc=";
   };
 
+  # Peewee 4 compatibility: https://github.com/etesync/etebase-py/pull/59
+  postPatch = ''
+    substituteInPlace etesync/api.py \
+      --replace-fail "from playhouse.sqlite_ext import SqliteExtDatabase" \
+        "from peewee import SqliteDatabase as SqliteExtDatabase"
+  '';
+
   propagatedBuildInputs = [
     appdirs
     asn1crypto
@@ -64,7 +71,6 @@ buildPythonPackage rec {
   '';
 
   meta = {
-    broken = lib.versionAtLeast peewee.version "4";
     homepage = "https://www.etesync.com/";
     description = "Python API to interact with an EteSync server";
     license = lib.licenses.lgpl3;
