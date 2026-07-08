From: "Peter Marreck" <lumbergh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: clarify interactive variant metadata
Date: Wed, 08 Jul 2026 01:19:05 +0000
Message-ID: <539426.patch.54940907f5bb@nixpkgs.nixlore.dev>
In-Reply-To: <539426@nixpkgs.nixlore.dev>
References: <539426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539426/commits/54940907f5bb18287d05ce5b91d045a10d423ea4
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/5.nix | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 5e89c04d4934..40bfda0645af 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -264,18 +264,30 @@ lib.warnIf (withDocs != null)
     meta = {
       homepage = "https://www.gnu.org/software/bash/";
       description =
-        "GNU Bourne-Again Shell, the de facto standard shell on Linux"
-        + lib.optionalString interactive " (for interactive use)";
-      longDescription = ''
-        Bash is the shell, or command language interpreter, that will
-        appear in the GNU operating system.  Bash is an sh-compatible
-        shell that incorporates useful features from the Korn shell
-        (ksh) and C shell (csh).  It is intended to conform to the IEEE
-        POSIX P1003.2/ISO 9945.2 Shell and Tools standard.  It offers
-        functional improvements over sh for both programming and
-        interactive use.  In addition, most sh scripts can be run by
-        Bash without modification.
-      '';
+        (if interactive then "Interactive" else "Non-interactive")
+        + " GNU Bourne-Again Shell, the de facto standard shell on Linux";
+      longDescription =
+        ''
+          Bash is the shell, or command language interpreter, that will
+          appear in the GNU operating system.  Bash is an sh-compatible
+          shell that incorporates useful features from the Korn shell
+          (ksh) and C shell (csh).  It is intended to conform to the IEEE
+          POSIX P1003.2/ISO 9945.2 Shell and Tools standard.  It offers
+          functional improvements over sh for both programming and
+          interactive use.  In addition, most sh scripts can be run by
+          Bash without modification.
+        ''
+        + lib.optionalString interactive ''
+
+          This variant includes readline support for interactive features
+          such as command history and line editing.
+        ''
+        + lib.optionalString (!interactive) ''
+
+          This variant omits readline support and interactive features
+          such as command history and line editing. For interactive use,
+          prefer bashInteractive.
+        '';
       license = lib.licenses.gpl3Plus;
       platforms = lib.platforms.all;
       # https://github.com/NixOS/nixpkgs/issues/333338
