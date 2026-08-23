From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.mkdocs-embed-file-plugin: unbreak by adding pyprojectVersionPatchHook (#555811)
Date: Sun, 23 Aug 2026 23:52:10 +0000
Message-ID: <555900.patch.7d5dbca098a5@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/7d5dbca098a5face4aafcd1c719f857739ce1ec8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-embed-file-plugin/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix b/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
index 7384e05e23b2..7ee1101d78c4 100644
--- a/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
@@ -10,6 +10,7 @@
   mkdocs-callouts,
   mkdocs-custom-tags-attributes,
   pymdown-extensions,
+  pyprojectVersionPatchHook,
   python-frontmatter,
   ruamel-yaml,
   setuptools,
@@ -31,6 +32,8 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     beautifulsoup4
     markdown
