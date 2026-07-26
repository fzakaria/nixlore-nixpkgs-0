From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pulsectl-asyncio: 1.2.2 -> 1.3.2
Date: Sun, 26 Jul 2026 09:02:45 +0000
Message-ID: <545884.patch.2cdce7cbdae1@nixpkgs.nixlore.dev>
In-Reply-To: <545884@nixpkgs.nixlore.dev>
References: <545884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545884/commits/2cdce7cbdae17d52332deb957b9057b28843bc15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mhthies/pulsectl-asyncio/releases/tag/vv1.3.2
---
 .../python-modules/pulsectl-asyncio/default.nix          | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pulsectl-asyncio/default.nix b/pkgs/development/python-modules/pulsectl-asyncio/default.nix
index a9006e6970fa..64e554383142 100644
--- a/pkgs/development/python-modules/pulsectl-asyncio/default.nix
+++ b/pkgs/development/python-modules/pulsectl-asyncio/default.nix
@@ -8,18 +8,19 @@
 
 buildPythonPackage rec {
   pname = "pulsectl-asyncio";
-  version = "1.2.2";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mhthies";
     repo = "pulsectl-asyncio";
     tag = "v${version}";
-    hash = "sha256-lHVLrkFdNM8Y4t6TcXYnX8sQ4COrW3vV2sTDWeI4xZU=";
+    hash = "sha256-SbNDX5tcNSfifT1Bpv5haKrPtkupH+bwM8Yc4jNbnz8=";
   };
 
   postPatch = ''
-    substituteInPlace setup.cfg --replace-fail "pulsectl >=23.5.0,<=24.11.0" "pulsectl >=23.5.0"
+    substituteInPlace pyproject.toml \
+      --replace-fail "pulsectl >=23.5.0,<=24.12.0" "pulsectl >=23.5.0"
   '';
 
   build-system = [ setuptools ];
@@ -34,7 +35,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings library for PulseAudio";
     homepage = "https://github.com/mhthies/pulsectl-asyncio";
-    changelog = "https://github.com/mhthies/pulsectl-asyncio/releases/tag/v${version}";
+    changelog = "https://github.com/mhthies/pulsectl-asyncio/releases/tag/v${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
