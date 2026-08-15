From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.discordpy: add optional-dependencies, do not overwrite patchPhase, use finalAttrs pattern
Date: Sat, 15 Aug 2026 21:22:13 +0000
Message-ID: <553123.patch.51356fbd9557@nixpkgs.nixlore.dev>
In-Reply-To: <553123@nixpkgs.nixlore.dev>
References: <553123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553123/commits/51356fbd955713fea2c9f74680d5cea01d32b8e5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/discordpy/default.nix      | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
index c25332464f07..5ec1779e8e7e 100644
--- a/pkgs/development/python-modules/discordpy/default.nix
+++ b/pkgs/development/python-modules/discordpy/default.nix
@@ -10,20 +10,20 @@
   pynacl,
   setuptools,
   withVoice ? true,
+  aiodns,
+  brotli,
+  orjson,
 }:
 
-let
+buildPythonPackage (finalAttrs: {
   pname = "discord.py";
   version = "2.6.4";
-in
-buildPythonPackage {
-  inherit pname version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Rapptz";
     repo = "discord.py";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-glFXgTNdOQ3cG/jlvi/1ASon2HpcoKli45IhLhjpIvA=";
   };
 
@@ -33,9 +33,18 @@ buildPythonPackage {
     aiohttp
     audioop-lts
   ]
-  ++ lib.optionals withVoice [ pynacl ];
+  ++ lib.optionals withVoice finalAttrs.passthru.optional-dependencies.voice;
 
-  patchPhase = lib.optionalString withVoice ''
+  optional-dependencies = {
+    speed = [
+      aiodns
+      brotli
+      orjson
+    ];
+    voice = [ pynacl ];
+  };
+
+  postPatch = lib.optionalString withVoice ''
     substituteInPlace "discord/opus.py" \
       --replace-fail "ctypes.util.find_library('opus')" "'${libopus}/lib/libopus${stdenv.hostPlatform.extensions.sharedLibrary}'"
 
@@ -59,8 +68,8 @@ buildPythonPackage {
   meta = {
     description = "Python wrapper for the Discord API";
     homepage = "https://discordpy.rtfd.org/";
-    changelog = "https://github.com/Rapptz/discord.py/blob/v${version}/docs/whats_new.rst";
+    changelog = "https://github.com/Rapptz/discord.py/blob/${finalAttrs.src.tag}/docs/whats_new.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ getpsyched ];
   };
-}
+})
