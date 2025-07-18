From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3.pkgs.sphinx-version-warning: Fix build with sphinx-prompt=1.10.0
Date: Fri, 18 Jul 2025 18:32:52 +0000
Message-ID: <426455.patch.45c9102206da@nixpkgs.nixlore.dev>
In-Reply-To: <426455@nixpkgs.nixlore.dev>
References: <426455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426455/commits/45c9102206dadb658dda418a5743a1cf762227b5
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-version-warning/default.nix         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-version-warning/default.nix b/pkgs/development/python-modules/sphinx-version-warning/default.nix
index 22ccb2d67599..f7f2863a3310 100644
--- a/pkgs/development/python-modules/sphinx-version-warning/default.nix
+++ b/pkgs/development/python-modules/sphinx-version-warning/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage {
     "doc"
   ];
 
+  postPatch = ''
+    substituteInPlace docs/conf.py --replace-fail "sphinx-prompt" "sphinx_prompt"
+  '';
+
   src = fetchFromGitHub {
     owner = "humitos";
     repo = "sphinx-version-warning";
