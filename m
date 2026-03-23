From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.disnake: enable tests
Date: Mon, 23 Mar 2026 05:58:20 +0000
Message-ID: <502421.patch.47cde419adf2@nixpkgs.nixlore.dev>
In-Reply-To: <502421@nixpkgs.nixlore.dev>
References: <502421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502421/commits/47cde419adf22f385ac681c3a69e8a117a0ad93e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/disnake/default.nix            | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
index 8d55945b97c8..21deeddc5e7f 100644
--- a/pkgs/development/python-modules/disnake/default.nix
+++ b/pkgs/development/python-modules/disnake/default.nix
@@ -7,6 +7,9 @@
   typing-extensions,
   libopus,
   pynacl,
+  pytestCheckHook,
+  pytest-asyncio,
+  looptime,
   withVoice ? true,
   ffmpeg,
 }:
@@ -42,8 +45,16 @@ buildPythonPackage rec {
       --replace-fail 'executable: str = "ffmpeg"' 'executable: str="${ffmpeg}/bin/ffmpeg"'
   '';
 
-  # Only have integration tests with discord
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    looptime
+  ];
+
+  pytestFlags = [
+    # DeprecationWarning: There is no current event loop
+    "-Wignore::DeprecationWarning"
+  ];
 
   pythonImportsCheck = [
     "disnake"
