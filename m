From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: fix CVE-2024-53920
Date: Tue, 15 Sep 2026 13:51:48 +0000
Message-ID: <563590.patch.adad372c3c55@nixpkgs.nixlore.dev>
In-Reply-To: <563590@nixpkgs.nixlore.dev>
References: <563590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563590/commits/adad372c3c557a6f3d95836e23f8d407fab2d945
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, Emacs' fix for the CVE-2024-53920 arbitrary code
execution vulnerability was incomplete and the upstream maintainers just
announced an updated patch for it on their mailing list.

This means that the Emacs currently contained in nixpkgs is subject to
an arbitrary code execution vulnerability.

See also:
<https://lwn.net/Articles/1094224/>
<https://lwn.net/ml/all/87tsnskt3e.fsf%40athena.silentflame.com/>
---
 pkgs/applications/editors/emacs/sources.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 33079d475832..226649bbae94 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -111,6 +111,13 @@ in
     variant = "mainline";
     rev = "emacs-31.1";
     hash = "sha256-lFT5Vt49G17t/fRm5yppO5p9ui10I9JNJVaGO1GPZFI=";
+    patches = fetchpatch: [
+      (fetchpatch {
+        name = "CVE-2024-53920.patch";
+        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=abc802ee2eb0b1663349ddf22a461f8e54a383fb";
+        hash = "sha256-ViRD4E27WDs7lLO6YPNroMo3Zq5/ASqMlmNtVI1V/Lo=";
+      })
+    ];
   });
 
   emacs30-macport = import ./make-emacs.nix (mkArgs {
