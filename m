From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.cwl-utils: fix build
Date: Mon, 23 Mar 2026 04:22:33 +0000
Message-ID: <502396.patch.8584fe3df5bb@nixpkgs.nixlore.dev>
In-Reply-To: <502396@nixpkgs.nixlore.dev>
References: <502396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502396/commits/8584fe3df5bbd99f2209eacc71401614adf3373c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cwl-utils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/cwl-utils/default.nix b/pkgs/development/python-modules/cwl-utils/default.nix
index 66334e24b503..1fc74aa16a1a 100644
--- a/pkgs/development/python-modules/cwl-utils/default.nix
+++ b/pkgs/development/python-modules/cwl-utils/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage rec {
     hash = "sha256-A9+JvtSTPfXK/FGJ8pplT06kkuatZu1fgjjmg74oTvE=";
   };
 
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace-fail "ruamel.yaml >= 0.17.6, < 0.19" "ruamel.yaml"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
