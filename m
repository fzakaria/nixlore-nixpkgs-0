From: "Elmo Todurov" <elmo_git@todurov.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwarf-fortress-packages.dwarf-fortress_0_47_05.dfhack: use cizra fork
Date: Tue, 06 Oct 2026 10:19:16 +0000
Message-ID: <570829.patch.96410fe78742@nixpkgs.nixlore.dev>
In-Reply-To: <570829@nixpkgs.nixlore.dev>
References: <570829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570829/commits/96410fe787426da144ca97ff4bc4c30295f901c2
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/df.lock.json       | 11 +++++-----
 pkgs/games/dwarf-fortress/dfhack/default.nix | 23 +++++++++++++-------
 pkgs/games/dwarf-fortress/update.rb          | 19 +++++++++++++---
 3 files changed, 37 insertions(+), 16 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index 8d9e68880a6a..af9b1a77aad7 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -100,13 +100,14 @@
           }
         },
         "hack": {
-          "version": "0.47.05-r8",
+          "version": "0.47.05-r9",
           "git": {
-            "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "0.47.05-r8",
-            "outputHash": "sha256-y5XluaNU0ewUg2uAd77+h80CYDwNr1rsxB8IslZWip8="
+            "url": "https://github.com/cizra/dfhack.git",
+            "revision": "d61235c5ad8f9de506c9f68f54680b1bbd3b7a96",
+            "outputHash": "sha256-StyOYmBw1EenxyuiPvn+eU/o3YHAvguVXaScU4Fh75M=",
+            "refType": "rev"
           },
-          "xmlRev": "afe7e908e9e7e863412e8983f9feb2b999fae498"
+          "xmlRev": "172b218857ef6b02cb9106d72052392f521bcc8f"
         }
       },
       "0.44.12": {
diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 1bd3a49945c9..108f3bbe908f 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitHub,
+  fetchgit,
   fetchpatch,
   cmake,
   fmt,
@@ -108,13 +108,19 @@ stdenv.mkDerivation {
   inherit version;
 
   # Beware of submodules
-  src = fetchFromGitHub {
-    owner = "DFHack";
-    repo = "dfhack";
-    tag = release.git.revision;
-    hash = release.git.outputHash;
-    fetchSubmodules = true;
-  };
+  src = fetchgit (
+    {
+      inherit (release.git) url;
+      hash = release.git.outputHash;
+      fetchSubmodules = true;
+    }
+    // (
+      if (release.git.refType or "tag") == "rev" then
+        { rev = release.git.revision; }
+      else
+        { tag = release.git.revision; }
+    )
+  );
 
   patches =
     optional (versionOlder version "0.44.12-r3") (fetchpatch {
@@ -267,6 +273,7 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [
       robbinch
       a1russell
+      cizra
       numinit
     ];
   };
diff --git a/pkgs/games/dwarf-fortress/update.rb b/pkgs/games/dwarf-fortress/update.rb
index d00fd1d1a750..5193fd78fe49 100755
--- a/pkgs/games/dwarf-fortress/update.rb
+++ b/pkgs/games/dwarf-fortress/update.rb
@@ -154,7 +154,7 @@ class DFUrl < Struct.new(:url, :output_hash, keyword_init: true)
   end
 end
 
-class DFGithub < Struct.new(:url, :revision, :output_hash, keyword_init: true)
+class DFGithub < Struct.new(:url, :revision, :output_hash, :ref_type, keyword_init: true)
   include Mergeable
   extend Mergeable
 
@@ -166,7 +166,7 @@ class DFGithub < Struct.new(:url, :revision, :output_hash, keyword_init: true)
       url: self.url,
       revision: self.revision,
       outputHash: self.output_hash
-    }
+    }.tap { _1[:refType] = self.ref_type if self.ref_type }
   end
 
   # Returns or computes the output hash.
@@ -186,7 +186,8 @@ class DFGithub < Struct.new(:url, :revision, :output_hash, keyword_init: true)
     DFGithub.new(
       url: hash.fetch(:url),
       revision: hash.fetch(:revision),
-      output_hash: hash[:outputHash]
+      output_hash: hash[:outputHash],
+      ref_type: hash[:refType]
     )
   end
 end
@@ -595,6 +596,18 @@ end
 new_df_lock = DFLock.new
 new_df_lock.load! cutoff: '0.44'
 
+# DF 0.47.05 needs the maintained r9 branch rather than the upstream r8 tag.
+new_df_lock.game.versions.fetch('0.47.05').hack = DFHackVersion.new(
+  version: '0.47.05-r9',
+  git: DFGithub.new(
+    url: 'https://github.com/cizra/dfhack.git',
+    revision: 'd61235c5ad8f9de506c9f68f54680b1bbd3b7a96',
+    output_hash: 'sha256-StyOYmBw1EenxyuiPvn+eU/o3YHAvguVXaScU4Fh75M=',
+    ref_type: 'rev'
+  ),
+  xml_rev: '172b218857ef6b02cb9106d72052392f521bcc8f'
+)
+
 df_lock_file = File.join(__dir__, 'df.lock.json')
 df_lock, df_lock_json = if File.file?(df_lock_file)
                           json = JSON.parse(File.read(df_lock_file), symbolize_names: true)
