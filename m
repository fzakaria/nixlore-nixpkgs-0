From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.gtts-token: modernize
Date: Fri, 31 Jul 2026 14:16:25 +0000
Message-ID: <547770.patch.9ce95861997f@nixpkgs.nixlore.dev>
In-Reply-To: <547770@nixpkgs.nixlore.dev>
References: <547770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547770/commits/9ce95861997fcc437a0d1b061813a3931fc37619
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gtts-token/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gtts-token/default.nix b/pkgs/development/python-modules/gtts-token/default.nix
index d308b2d8c2d9..733830956ad9 100644
--- a/pkgs/development/python-modules/gtts-token/default.nix
+++ b/pkgs/development/python-modules/gtts-token/default.nix
@@ -7,16 +7,18 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gtts-token";
   version = "1.1.4";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "boudewijn26";
     repo = "gTTS-token";
-    rev = "v${version}";
-    sha256 = "0vr52zc0jqyfvsccl67j1baims3cdx2is1y2lpx2kav9gadkn8hp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FyI7m3ppqyn6pcIHHUVvbOga1QryGMqY3s5jCdgXJW8=";
   };
 
   build-system = [ setuptools ];
@@ -28,10 +30,12 @@ buildPythonPackage rec {
   # requires internet access
   disabledTests = [ "test_real" ];
 
+  pythonImportsCheck = [ "gtts_token" ];
+
   meta = {
     description = "Calculates a token to run the Google Translate text to speech";
     homepage = "https://github.com/boudewijn26/gTTS-token";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ makefu ];
   };
-}
+})
