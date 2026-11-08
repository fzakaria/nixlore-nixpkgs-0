From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.vsts: fix build with setuptools 83
Date: Sun, 08 Nov 2026 10:41:13 +0000
Message-ID: <584898.patch.936d4d7fcf5c@nixpkgs.nixlore.dev>
In-Reply-To: <584898@nixpkgs.nixlore.dev>
References: <584898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584898/commits/936d4d7fcf5cf2a0743e3b162bae68c1dd3c3cb6
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/vsts/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/vsts/default.nix b/pkgs/development/python-modules/vsts/default.nix
index 59c647b1c837..1dce4115e082 100644
--- a/pkgs/development/python-modules/vsts/default.nix
+++ b/pkgs/development/python-modules/vsts/default.nix
@@ -23,6 +23,9 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace setup.py --replace-fail "msrest>=0.6.0,<0.7.0" "msrest"
+    substituteInPlace vsts/__init__.py \
+      --replace-fail "import pkg_resources" "import pkgutil" \
+      --replace-fail "pkg_resources.declare_namespace(__name__)" "__path__ = pkgutil.extend_path(__path__, __name__)"
   '';
 
   # Tests are highly impure
