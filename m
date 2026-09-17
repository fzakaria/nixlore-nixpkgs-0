From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/33] sqlite: remove unpatched and unused scripts
Date: Thu, 17 Sep 2026 10:09:17 +0000
Message-ID: <564161.patch.ece155fbad2d@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/ece155fbad2d00353fba688ce9a1391b56e0edce
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 7f4becd3b158..99b5d85556bb 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -187,6 +187,10 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $doc/share/doc
     unzip $docsrc
     mv sqlite-doc-${archiveVersion finalAttrs.version} $doc/share/doc/sqlite
+    # These scripts use a custom tclsh.docsrc shell that is not available, so we can't patch them.
+    # The search button is hidden via css in this zip file anyway, so we can remove them completely.
+    rm $doc/share/doc/sqlite/search
+    rm -r $doc/share/doc/sqlite/search.d
   '';
 
   # SQLite’s tests are unreliable on Darwin. Sometimes they run successfully, but often they do not.
