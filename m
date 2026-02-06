From: "Julio Merino" <julio@meroh.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticket: init at 0.3.2
Date: Fri, 06 Feb 2026 02:18:12 +0000
Message-ID: <487500.patch.70ddd4f18207@nixpkgs.nixlore.dev>
In-Reply-To: <487500@nixpkgs.nixlore.dev>
References: <487500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487500/commits/70ddd4f182070d88d6278e150d3337dceaa69b45
X-GitHub-Login: jmmv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ticket/package.nix    | 89 +++++++++++++++++++++++++++
 pkgs/by-name/ti/ticket/progname.patch | 71 +++++++++++++++++++++
 2 files changed, 160 insertions(+)
 create mode 100644 pkgs/by-name/ti/ticket/package.nix
 create mode 100644 pkgs/by-name/ti/ticket/progname.patch

diff --git a/pkgs/by-name/ti/ticket/package.nix b/pkgs/by-name/ti/ticket/package.nix
new file mode 100644
index 000000000000..d96285276e6d
--- /dev/null
+++ b/pkgs/by-name/ti/ticket/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  bash,
+  coreutils,
+  gnused,
+  gawk,
+  findutils,
+  gnugrep,
+  jq,
+  ripgrep,
+}:
+
+stdenvNoCC.mkDerivation (final: {
+  pname = "ticket";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "wedow";
+    repo = "ticket";
+    rev = "v${final.version}";
+    hash = "sha256-orxqAwJBL+LHe+I9M+djYGa/yfvH67HdR/VVy8fdg90=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  patches = [ ./progname.patch ];
+
+  postPatch = ''
+    sed -i 's/^readonly PROGNAME=.*$/readonly PROGNAME=tk/' ticket
+  '';
+
+  dontBuild = true;
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # Verify that tk prints "tk" as the program name, not ".tk-wrapped", based
+    # on the local progname.patch that we apply.
+    if ! $out/bin/tk --help 2>&1 | grep -q "^tk - minimal ticket system"; then
+      echo "ERROR: tk --help does not show correct program name" 1>&2
+      $out/bin/tk --help 1>&2 | head -5
+      exit 1
+    fi
+
+    runHook postInstallCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ticket $out/bin/tk
+
+    wrapProgram $out/bin/tk \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          coreutils
+          gnused
+          gawk
+          findutils
+          gnugrep
+          jq
+          ripgrep
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Git-backed issue tracker for AI agents";
+    longDescription = ''
+      The git-backed issue tracker for AI agents. Rooted in the Unix Philosophy,
+      tk is a minimal ticket system with dependency tracking. Tickets are markdown
+      files with YAML frontmatter in .tickets/.
+    '';
+    homepage = "https://github.com/wedow/ticket";
+    changelog = "https://github.com/wedow/ticket/blob/v${final.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jmmv ];
+    mainProgram = "tk";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ti/ticket/progname.patch b/pkgs/by-name/ti/ticket/progname.patch
new file mode 100644
index 000000000000..1809a56fa0c9
--- /dev/null
+++ b/pkgs/by-name/ti/ticket/progname.patch
@@ -0,0 +1,71 @@
+--- a/ticket
++++ b/ticket
+@@ -4,6 +4,8 @@
+ # ticket - minimal ticket system with dependency tracking
+ # Stores markdown files with YAML frontmatter in .tickets/
+ 
++readonly PROGNAME="$(basename "$0")"
++
+ # Find .tickets directory by walking parent directories
+ find_tickets_dir() {
+     # Explicit env var takes priority
+@@ -247,7 +249,7 @@
+ 
+ cmd_status() {
+     if [[ $# -lt 2 ]]; then
+-        echo "Usage: $(basename "$0") status <id> <status>" >&2
++        echo "Usage: $PROGNAME status <id> <status>" >&2
+         echo "Valid statuses: $VALID_STATUSES" >&2
+         return 1
+     fi
+@@ -266,7 +268,7 @@
+ 
+ cmd_start() {
+     if [[ $# -lt 1 ]]; then
+-        echo "Usage: $(basename "$0") start <id>" >&2
++        echo "Usage: $PROGNAME start <id>" >&2
+         return 1
+     fi
+     cmd_status "$1" "in_progress"
+@@ -274,7 +276,7 @@
+ 
+ cmd_close() {
+     if [[ $# -lt 1 ]]; then
+-        echo "Usage: $(basename "$0") close <id>" >&2
++        echo "Usage: $PROGNAME close <id>" >&2
+         return 1
+     fi
+     cmd_status "$1" "closed"
+@@ -282,7 +284,7 @@
+ 
+ cmd_reopen() {
+     if [[ $# -lt 1 ]]; then
+-        echo "Usage: $(basename "$0") reopen <id>" >&2
++        echo "Usage: $PROGNAME reopen <id>" >&2
+         return 1
+     fi
+     cmd_status "$1" "open"
+@@ -1432,12 +1434,10 @@
+ }
+ 
+ cmd_help() {
+-    local cmd
+-    cmd=$(basename "$0")
+     cat << EOF
+-$cmd - minimal ticket system with dependency tracking
++$PROGNAME - minimal ticket system with dependency tracking
+ 
+-Usage: $cmd <command> [args]
++Usage: $PROGNAME <command> [args]
+ 
+ Commands:
+   create [title] [options] Create ticket, prints ID
+@@ -1471,7 +1471,7 @@
+   migrate-beads            Import tickets from .beads/issues.jsonl
+ 
+ Tickets stored as markdown files in .tickets/
+-Supports partial ID matching (e.g., '$cmd show 5c4' matches 'nw-5c46')
++Supports partial ID matching (e.g., '$PROGNAME show 5c4' matches 'nw-5c46')
+ EOF
+ }
+ 
