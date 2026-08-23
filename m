From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-embed-file-plugin: unbreak by adding pyprojectVersionPatchHook
Date: Sun, 23 Aug 2026 17:56:51 +0000
Message-ID: <555811.patch.d055468ad223@nixpkgs.nixlore.dev>
In-Reply-To: <555811@nixpkgs.nixlore.dev>
References: <555811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555811/commits/d055468ad223545d9aef233530a7c3e8d7778e78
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
