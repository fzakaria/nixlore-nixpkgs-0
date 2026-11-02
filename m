From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.numpy-typing-compat: relax requirement on uv_build
Date: Mon, 02 Nov 2026 22:32:26 +0000
Message-ID: <582437.patch.750b4de17304@nixpkgs.nixlore.dev>
In-Reply-To: <582437@nixpkgs.nixlore.dev>
References: <582437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582437/commits/750b4de1730446e8fbb7486782ffda15bfb0d105
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpy-typing-compat/default.nix           | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/numpy-typing-compat/default.nix b/pkgs/development/python-modules/numpy-typing-compat/default.nix
index 78747203953c..442244fbc4d9 100644
--- a/pkgs/development/python-modules/numpy-typing-compat/default.nix
+++ b/pkgs/development/python-modules/numpy-typing-compat/default.nix
@@ -16,6 +16,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-GIWmeOmiRWSDntXRcRwAMXNft95/C17YjVUOXUWo1Pk=";
   };
 
+  # uv_build specified with lower and upper bounds, but we're past the upper bound
+  postPatch = ''
+    sed -i 's/uv_build[<>=0-9.,]*[0-9]/uv_build/g' pyproject.toml
+  '';
+
   build-system = [
     uv-build
   ];
