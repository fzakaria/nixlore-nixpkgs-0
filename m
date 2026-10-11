From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiokef: unbreak python3.14
Date: Sun, 11 Oct 2026 13:13:46 +0000
Message-ID: <572807.patch.8be04d0cbdc0@nixpkgs.nixlore.dev>
In-Reply-To: <572807@nixpkgs.nixlore.dev>
References: <572807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572807/commits/8be04d0cbdc0a4f17a21870000c623ed03fc26ea
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiokef/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/aiokef/default.nix b/pkgs/development/python-modules/aiokef/default.nix
index 0067997865ba..857668cc2500 100644
--- a/pkgs/development/python-modules/aiokef/default.nix
+++ b/pkgs/development/python-modules/aiokef/default.nix
@@ -26,6 +26,10 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace tox.ini \
       --replace "--mypy" ""
+    # For python3.14 compatability
+    substituteInPlace aiokef/aiokef.py \
+      --replace-fail  'self._loop = loop or asyncio.get_event_loop()' \
+                      'self._loop = loop if loop is not None else asyncio.new_event_loop()'
   '';
 
   dependencies = [
