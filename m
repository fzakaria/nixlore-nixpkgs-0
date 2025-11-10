From: "midischwarz12" <midischwarz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosOptionsDoc: remove documentType arg
Date: Mon, 10 Nov 2025 04:22:02 +0000
Message-ID: <460247.patch.296801341375@nixpkgs.nixlore.dev>
In-Reply-To: <460247@nixpkgs.nixlore.dev>
References: <460247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460247/commits/296801341375b61005f9e4d7f51909222eb46361
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/options-doc.nix                   |  1 -
 nixos/doc/manual/default.nix                      |  1 -
 nixos/doc/manual/release-notes/rl-2511.section.md |  2 ++
 nixos/lib/make-options-doc/default.nix            | 12 ++++++------
 pkgs/by-name/tr/treefmt/options-doc.nix           |  1 -
 5 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/doc/doc-support/options-doc.nix b/doc/doc-support/options-doc.nix
index aa24f16901c5..3dec81b4bcb1 100644
--- a/doc/doc-support/options-doc.nix
+++ b/doc/doc-support/options-doc.nix
@@ -23,6 +23,5 @@ let
 in
 nixosOptionsDoc {
   inherit (modules) options;
-  documentType = "none";
   transformOptions = opt: opt // { declarations = map transformDeclaration opt.declarations; };
 }
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index b552986f526b..ba376636046c 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -89,7 +89,6 @@ let
               decl
           ) opt.declarations;
         };
-      documentType = "none";
       variablelistId = "test-options-list";
       optionIdPrefix = "test-opt-";
     };
diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 62a06ed4e111..1ddc677d397e 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -219,6 +219,8 @@
 
 - `miniflux` no longer uses the hstore PostgreSQL extension. Having the extension would prevent Miniflux from starting. In case you are managing your `miniflux` PostgreSQL database externally, disable the extension with `DROP EXTENSION IF EXISTS hstore;`.
 
+- `nixosOptionsDoc` argument `documentType` has been deprecated. It was a no-op and added no additional behavior.
+
 - `netbox-manage` script created by the `netbox` module no longer uses `sudo -u netbox` internally. It can be run as root and will change it's user to `netbox` using `runuser`.
 
 - NixOS display manager modules now strictly use tty1, where many of them previously used tty7. Options to configure display managers' VT have been dropped. A configuration with a display manager enabled will not start `getty@tty1.service`, even if the system is forced to boot into `multi-user.target` instead of `graphical.target`.
diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 67c0fb130db1..75b3385e2abe 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -91,9 +91,8 @@
   lib,
   options,
   transformOptions ? lib.id, # function for additional transformations of the options
-  documentType ? "appendix",
-  # TODO deprecate "appendix" in favor of "none"
-  #      and/or rename function to moduleOptionDoc for clean slate
+  documentType ? null,
+  # TODO  rename function to moduleOptionDoc for clean slate
 
   # If you include more than one option list into a document, you need to
   # provide different ids.
@@ -108,9 +107,10 @@
   # instead of printing warnings for eg options with missing descriptions (which may be lost
   # by nix build unless -L is given), emit errors instead and fail the build
   warningsAreErrors ? true,
-}:
+}@args:
 
-let
+lib.warnIf (args ? documentType)
+(let
   rawOpts = lib.optionAttrSetToDocList options;
   transformedOpts = map transformOptions rawOpts;
   filteredOpts = lib.filter (opt: opt.visible && !opt.internal) transformedOpts;
@@ -246,4 +246,4 @@ rec {
           echo "file json $dst/options.json" >> $out/nix-support/hydra-build-products
           echo "file json-br $dst/options.json.br" >> $out/nix-support/hydra-build-products
       '';
-}
+})
diff --git a/pkgs/by-name/tr/treefmt/options-doc.nix b/pkgs/by-name/tr/treefmt/options-doc.nix
index c0e14ba4e71c..d2ec0c305edc 100644
--- a/pkgs/by-name/tr/treefmt/options-doc.nix
+++ b/pkgs/by-name/tr/treefmt/options-doc.nix
@@ -25,7 +25,6 @@ let
     };
 in
 nixosOptionsDoc {
-  documentType = "none";
   options = removeAttrs configuration.options [ "_module" ];
   transformOptions = opt: opt // { declarations = map transformDeclaration opt.declarations; };
 }
