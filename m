From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: fix .dir-locals.el arbitrary code execution
Date: Sat, 14 Nov 2026 04:12:28 +0000
Message-ID: <587956.patch.1b9e116f4d2c@nixpkgs.nixlore.dev>
In-Reply-To: <587956@nixpkgs.nixlore.dev>
References: <587956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587956/commits/1b9e116f4d2c34428462a2baad00d91c4f43d344
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

X3r0Day discovered that Emacs 31.1 did not adequately validate the
contents of .dir-locals.el before executing code there.

Emacs 30.2 is unaffected.

A patch from Stefan Monnier is attached and will be included in our
upcoming 31.2 release.

For full details on the vulnerability please see
<https://debbugs.gnu.org/82213>.

 Notes:
 - Commit message taken verbatim from https://www.openwall.com/lists/oss-security/2026/11/11/7
 - No CVE assigned nor requested, see https://debbugs.gnu.org/cgi/bugreport.cgi?bug=82213#16
 - Verified that patched binary is not affected, by way of both PoCs on https://debbugs.gnu.org/cgi/bugreport.cgi?bug=82213#5
 - Also, applied https://github.com/emacsmirror/emacs/commit/5bf385dad6e5a2c2a9584252b99484cdbfeae66b.patch,
 to fix regression described here: https://lists.gnu.org/archive/html/emacs-devel/2026-11/msg00353.html

 Refs:
 - https://debbugs.gnu.org/cgi/bugreport.cgi?bug=82213
 - https://lists.gnu.org/archive/html/emacs-devel/2026-11/msg00300.html

Thanks to @jian-lin for reporting this privately to me.

Co-authored-by: LIN, Jian <me@linj.tech>
---
 pkgs/applications/editors/emacs/sources.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 6f542d489c2b..98b888d710e2 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -126,6 +126,16 @@ in
         url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=abc802ee2eb0b1663349ddf22a461f8e54a383fb";
         hash = "sha256-ViRD4E27WDs7lLO6YPNroMo3Zq5/ASqMlmNtVI1V/Lo=";
       })
+      (fetchpatch {
+        name = "fix-arbitrary-code-execution-in-dot-dir-locals-dot-el-handling.patch";
+        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=205ae0b0583dbfe09e258164adbc49e130645221";
+        hash = "sha256-rayjdQz0gCLAXP6Rkm+bzWrTM7lVvIPc66iPMPMyauc=";
+      })
+      (fetchpatch {
+        name = "fix-regression-after--fix-arbitrary-code-execution-in-dot-dir-locals-dot-el-handling.patch";
+        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=5bf385dad6e5a2c2a9584252b99484cdbfeae66b";
+        hash = "sha256-ucrwZ+r6mKdw/fmJIyFxOjFSnA0CI8nVsDQutJloGSU=";
+      })
     ];
   });
 
