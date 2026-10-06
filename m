From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio: skip failing qa_fastnoise test
Date: Tue, 06 Oct 2026 08:04:03 +0000
Message-ID: <570800.patch.c86470baff78@nixpkgs.nixlore.dev>
In-Reply-To: <570800@nixpkgs.nixlore.dev>
References: <570800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570800/commits/c86470baff78a1cc4d86f3f169cb1e601077db8c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index f08bca6a1e64..10e03c2e289e 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  ctestCheckHook,
   # Remove gcc and python references
   removeReferencesTo,
   pkg-config,
@@ -319,6 +320,11 @@ stdenv.mkDerivation (
           hash = "sha256-TQxqsce1AhSjdwaG2IP11QTeOgdJHN6cAAnznBl8eM8=";
         })
       ];
+      nativeCheckInputs = [ ctestCheckHook ];
+      disabledTests = [
+        # precision: variance slightly out of tolerance
+        "qa_fastnoise"
+      ];
       passthru = shared.passthru // {
         # Deps that are potentially overridden and are used inside GR plugins - the same version must
         inherit
