From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.oxenstored: patch with XSA-512
Date: Tue, 08 Sep 2026 12:19:14 +0000
Message-ID: <561237.patch.d8a628df371e@nixpkgs.nixlore.dev>
In-Reply-To: <561237@nixpkgs.nixlore.dev>
References: <561237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561237/commits/d8a628df371e38d77b7849ed6b83be2614a1b409
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

            Xen Security Advisory CVE-2026-79604 / XSA-512
                               version 3

             oxenstored: Unbounded accumulation of watches

Oxenstored maintains two datastructures about watches; one global trie,
and one hashtable tracked per domain.  When a xenbus reconnect is
requested, watches are not cleared out of the global trie.

A guest can cause unbounded memory usage in oxenstored.  This can lead
to a system-wide DoS.

This is the XAPI oxenstored patch.

https://xenbits.xenproject.org/xsa/advisory-512.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../ocaml-modules/oxenstored/default.nix           | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/oxenstored/default.nix b/pkgs/development/ocaml-modules/oxenstored/default.nix
index 9c8cdd4e826b..883be23d57c9 100644
--- a/pkgs/development/ocaml-modules/oxenstored/default.nix
+++ b/pkgs/development/ocaml-modules/oxenstored/default.nix
@@ -3,6 +3,7 @@
   buildDunePackage,
   fetchFromGitHub,
   replaceVars,
+  fetchpatch,
   dune-site,
   fmt,
   xen,
@@ -25,7 +26,18 @@ buildDunePackage (finalAttrs: {
     hash = "sha256-+JXgVO6m63sPzVTwpq/ztDBx/x/g5vtU1Xbcd+t5ons=";
   };
 
-  patches = [ (replaceVars ./xen-paths.patch { inherit xen; }) ];
+  patches = [
+    (replaceVars ./xen-paths.patch { inherit xen; })
+
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa512-oxenstored-1.patch";
+      hash = "sha256-+IWQTWIPrSJGGUCoLykYXQgVMBzTxgDpXLz0aTzk1dk=";
+    })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa512-oxenstored-2.patch";
+      hash = "sha256-1u/X7hRA1omTVK5lRKrzyY0eIQC9zcea6XyGE3mEgeE=";
+    })
+  ];
 
   buildInputs = [
     dune-site
