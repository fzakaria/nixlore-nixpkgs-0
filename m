From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.bleak-retry-connector: fix build on Darwin
Date: Thu, 25 Dec 2025 03:12:05 +0000
Message-ID: <473993.patch.66c1d7ac0640@nixpkgs.nixlore.dev>
In-Reply-To: <473993@nixpkgs.nixlore.dev>
References: <473993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473993/commits/66c1d7ac0640b05bec9f0ce9ceecde01f9d081ed
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move dbus-fast from Linux only to all platforms.
---
 .../python-modules/bleak-retry-connector/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bleak-retry-connector/default.nix b/pkgs/development/python-modules/bleak-retry-connector/default.nix
index 9490795d769a..3c4acd157be3 100644
--- a/pkgs/development/python-modules/bleak-retry-connector/default.nix
+++ b/pkgs/development/python-modules/bleak-retry-connector/default.nix
@@ -29,10 +29,10 @@ buildPythonPackage rec {
 
   dependencies = [
     bleak
+    dbus-fast
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     bluetooth-adapters
-    dbus-fast
   ];
 
   nativeCheckInputs = [
