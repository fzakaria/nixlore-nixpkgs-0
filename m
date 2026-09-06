From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.nltk: 3.10.0 -> 3.10.3
Date: Sun, 06 Sep 2026 20:47:12 +0000
Message-ID: <560686.patch.44d4339dab84@nixpkgs.nixlore.dev>
In-Reply-To: <560686@nixpkgs.nixlore.dev>
References: <560686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560686/commits/44d4339dab840c0b60dfce267aacc95ac7f8b695
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://redirect.github.com/nltk/nltk/compare/v3.10.0...v3.10.3

Fixes CVE-2026-72818. Keep NLTK data symlinks usable by allowing read-only access within the immutable Nix store.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit 898f2911099e5165b8fa9aa601dca46b3f1782c3)
---
 pkgs/development/python-modules/nltk/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
index 1f4b97079bfa..b91a753eb068 100644
--- a/pkgs/development/python-modules/nltk/default.nix
+++ b/pkgs/development/python-modules/nltk/default.nix
@@ -24,22 +24,26 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nltk";
-  version = "3.10.0";
+  version = "3.10.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nltk";
     repo = "nltk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1iflqb3cOyaviW3IostFCuJtZ9KBZI0n9dfKfqqbcO0=";
+    hash = "sha256-PaMW9QNV+++Gz+OoG7m2VFn6L3vkG/Mg9ZLx9KlN19U=";
   };
 
   postPatch = ''
-    # In the nix store we trust
+    # NLTK's immutable-root model does not include the Nix store. Trust it for
+    # data roots and read-only symlinks produced by nltk-data-dir.
     substituteInPlace nltk/pathsec.py \
       --replace-fail 'if not (target == scoped_root or target.is_relative_to(scoped_root)):' \
                      'if not (target == scoped_root or target.is_relative_to(scoped_root) or target.is_relative_to("/nix/store")):' \
-      --replace-fail ' "/usr/share/nltk_data", ' ' "/usr/share/nltk_data", "/nix/store", '
+      --replace-fail 'candidate_locs = ["~/nltk_data", "/usr/share/nltk_data"]' \
+                     'candidate_locs = ["~/nltk_data", "/usr/share/nltk_data", "/nix/store"]' \
+      --replace-fail 'if ENFORCE and os.name == "posix":' \
+                     'if ENFORCE and os.name == "posix" and not (_is_readonly_mode(mode) and Path(os.path.abspath(raw_path)).is_relative_to("/nix/store")):'
   '';
 
   build-system = [ setuptools ];
