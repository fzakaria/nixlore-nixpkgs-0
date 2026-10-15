From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] command-not-found: move to package
Date: Thu, 15 Oct 2026 17:46:05 +0000
Message-ID: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
In-Reply-To: <574536@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536/commits/0d86b7ea3a312a114b9e0ab336aab725939066a6
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
Co-authored-by: Tom <github@thunze.de>
---
 .../command-not-found/command-not-found.nix   | 38 +++----
 .../command-not-found/command-not-found.pl    | 95 ------------------
 nixos/tests/command-not-found.nix             |  2 +-
 .../co/command-not-found/command-not-found.pl | 99 +++++++++++++++++++
 pkgs/by-name/co/command-not-found/package.nix | 59 +++++++++++
 5 files changed, 174 insertions(+), 119 deletions(-)
 delete mode 100644 nixos/modules/programs/command-not-found/command-not-found.pl
 create mode 100644 pkgs/by-name/co/command-not-found/command-not-found.pl
 create mode 100644 pkgs/by-name/co/command-not-found/package.nix

diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
index 120feacc61b9..e0b96f09b827 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.nix
+++ b/nixos/modules/programs/command-not-found/command-not-found.nix
@@ -1,8 +1,3 @@
-# This module provides suggestions of packages to install if the user
-# tries to run a missing command in Bash.  This is implemented using a
-# SQLite database that maps program names to Nix package names (e.g.,
-# "pdflatex" is mapped to "tetex").
-
 {
   config,
   lib,
@@ -12,20 +7,6 @@
 
 let
   cfg = config.programs.command-not-found;
-  commandNotFound = pkgs.replaceVarsWith {
-    name = "command-not-found";
-    dir = "bin";
-    src = ./command-not-found.pl;
-    isExecutable = true;
-    replacements = {
-      inherit (cfg) dbPath;
-      perl = pkgs.perl.withPackages (p: [
-        p.DBDSQLite
-        p.StringShellQuote
-      ]);
-    };
-  };
-
 in
 
 {
@@ -47,6 +28,17 @@ in
       '';
     };
 
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.command-not-found.override { inherit (cfg) dbPath; };
+      defaultText = lib.literalExpression ''
+        pkgs.command-not-found.override { inherit (cfg) dbPath; }
+      '';
+      description = ''
+        You can use a completely different `command-not-found` script here if you wish.
+      '';
+    };
+
     dbPath = lib.mkOption {
       type = lib.types.path;
       default = pkgs.path + "/programs.sqlite";
@@ -68,23 +60,23 @@ in
   config = lib.mkIf cfg.enable {
     programs.bash.interactiveShellInit = ''
       command_not_found_handle() {
-        '${commandNotFound}/bin/command-not-found' "$@"
+        '${lib.getExe cfg.package}' "$@"
       }
     '';
 
     programs.zsh.interactiveShellInit = ''
       command_not_found_handler() {
-        '${commandNotFound}/bin/command-not-found' "$@"
+        '${lib.getExe cfg.package}' "$@"
       }
     '';
 
     # NOTE: Fish by itself checks for nixos command-not-found, let's instead makes it explicit.
     programs.fish.interactiveShellInit = ''
       function fish_command_not_found
-         "${commandNotFound}/bin/command-not-found" $argv
+         "${lib.getExe cfg.package}" $argv
       end
     '';
 
-    environment.systemPackages = [ commandNotFound ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
deleted file mode 100644
index 306798609ec5..000000000000
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ /dev/null
@@ -1,95 +0,0 @@
-#! @perl@/bin/perl -w
-
-use strict;
-use DBI;
-use DBD::SQLite;
-use String::ShellQuote;
-use Config;
-
-my $program = $ARGV[0];
-
-my $dbPath = "@dbPath@";
-
-if (! -e $dbPath) {
-    print STDERR "$program: command not found\n";
-    print STDERR "\n";
-    print STDERR "command-not-found: Missing package database\n";
-    print STDERR "command-not-found is a tool for searching for missing packages.\n";
-    print STDERR "No database was found, this likely means the database hasn't been generated yet.\n";
-    print STDERR "This tool requires nix-channels to generate the database for the `nixos` channel.\n";
-    print STDERR "\n";
-    print STDERR "If you are using nix-channels you can run:\n";
-    print STDERR "    sudo nix-channel --update\n";
-    print STDERR "\n";
-    print STDERR "If you are using flakes, see nix-index and nix-index-database.\n";
-    print STDERR "\n";
-    print STDERR "If you would like to disable this message you can set:\n";
-    print STDERR "    programs.command-not-found.enable = false;\n";
-    exit 127;
-}
-
-my $dbh = DBI->connect("dbi:SQLite:dbname=$dbPath", "", "")
-    or die "cannot open database `$dbPath'";
-$dbh->{RaiseError} = 0;
-$dbh->{PrintError} = 0;
-
-my $system = $ENV{"NIX_SYSTEM"} // $Config{myarchname};
-
-my $res = $dbh->selectall_arrayref(
-    "select package from Programs where system = ? and name = ?",
-    { Slice => {} }, $system, $program);
-
-my $len = !defined $res ? 0 : scalar @$res;
-
-if ($len == 0) {
-    print STDERR "$program: command not found\n";
-} elsif ($len == 1) {
-    my $package = @$res[0]->{package};
-    if ($ENV{"NIX_AUTO_RUN"} // "") {
-        if ($ENV{"NIX_AUTO_RUN_INTERACTIVE"} // "") {
-            while (1) {
-                print STDERR "'$program' from package '$package' will be run, confirm? [yn]: ";
-                chomp(my $confirm = <STDIN>);
-                if (lc $confirm eq "n") {
-                    exit 0;
-                } elsif (lc $confirm eq "y") {
-                    last;
-                }
-            }
-        }
-        exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
-    } else {
-        print STDERR <<EOF;
-The program '$program' is not in your PATH. You can make it available in an
-ephemeral shell by typing:
-  nix-shell -p $package
-EOF
-    }
-} else {
-    if ($ENV{"NIX_AUTO_RUN"} // "") {
-        print STDERR "Select a package that provides '$program':\n";
-        for my $i (0 .. $len - 1) {
-            print STDERR "  [", $i + 1, "]: @$res[$i]->{package}\n";
-        }
-        my $choice = 0;
-        while (1) { # exec will break this loop
-            no warnings "numeric";
-            print STDERR "Your choice [1-${len}]: ";
-            # 0 can be invalid user input like non-number string
-            # so we start from 1
-            $choice = <STDIN> + 0;
-            if (1 <= $choice && $choice <= $len) {
-                exec("nix-shell", "-p", @$res[$choice - 1]->{package},
-                    "--run", shell_quote("exec", @ARGV));
-            }
-        }
-    } else {
-        print STDERR <<EOF;
-The program '$program' is not in your PATH. It is provided by several packages.
-You can make it available in an ephemeral shell by typing one of the following:
-EOF
-        print STDERR "  nix-shell -p $_->{package}\n" foreach @$res;
-    }
-}
-
-exit 127;
diff --git a/nixos/tests/command-not-found.nix b/nixos/tests/command-not-found.nix
index 2b509b3a0195..b64af3ada66c 100644
--- a/nixos/tests/command-not-found.nix
+++ b/nixos/tests/command-not-found.nix
@@ -42,7 +42,7 @@
       programs.command-not-found.dbPath = lib.toFile "fake-db" "";
     };
 
-  testScript = _: /* python */ ''
+  testScript = /* python */ ''
     machine.start()
     stdout = machine.fail("command-not-found 2>&1 this-command-doesnt-exist")
     assert "this-command-doesnt-exist: command not found" in stdout
diff --git a/pkgs/by-name/co/command-not-found/command-not-found.pl b/pkgs/by-name/co/command-not-found/command-not-found.pl
new file mode 100644
index 000000000000..9ce54033c273
--- /dev/null
+++ b/pkgs/by-name/co/command-not-found/command-not-found.pl
@@ -0,0 +1,99 @@
+#! @perl@/bin/perl -w
+
+use strict;
+use DBI;
+use DBD::SQLite;
+use String::ShellQuote;
+use Config;
+
+if (@ARGV < 1) {
+    print STDERR "command-not-found expects at least one argument.\n";
+    exit 127;
+}
+my $program = $ARGV[0];
+
+my $dbPath = "@dbPath@";
+if (! -e $dbPath) {
+    print STDERR "$program: command not found\n";
+    print STDERR "\n";
+    print STDERR "command-not-found: Missing package database\n";
+    print STDERR "command-not-found is a tool for searching for missing packages.\n";
+    print STDERR "No database was found, this likely means the database hasn't been generated yet.\n";
+    print STDERR "This tool requires nix-channels to generate the database for the `nixos` channel.\n";
+    print STDERR "\n";
+    print STDERR "If you are using nix-channels you can run:\n";
+    print STDERR "    sudo nix-channel --update\n";
+    print STDERR "\n";
+    print STDERR "If you are using flakes, see nix-index, nix-index-database, or use a channel tarball release.";
+    print STDERR "Channel tarball releases include the database `command-not-found' requires.\n";
+    print STDERR "\n";
+    print STDERR "If you would like to disable this message you can set:\n";
+    print STDERR "    programs.command-not-found.enable = false;\n";
+    exit 127;
+}
+
+my $dbh = DBI->connect("dbi:SQLite:dbname=$dbPath", "", "")
+    or die "cannot open database `$dbPath'";
+$dbh->{RaiseError} = 0;
+$dbh->{PrintError} = 0;
+
+my $system = $ENV{"NIX_SYSTEM"} // $Config{myarchname};
+
+my $res = $dbh->selectall_arrayref(
+    "select package from Programs where system = ? and name = ?",
+    { Slice => {} }, $system, $program);
+
+my $len = !defined $res ? 0 : scalar @$res;
+
+if ($len == 0) {
+    print STDERR "$program: command not found\n";
+} elsif ($len == 1) {
+    my $package = @$res[0]->{package};
+    if ($ENV{"NIX_AUTO_RUN"} // "") {
+        if ($ENV{"NIX_AUTO_RUN_INTERACTIVE"} // "") {
+            while (1) {
+                print STDERR "'$program' from package '$package' will be run, confirm? [yn]: ";
+                chomp(my $confirm = <STDIN>);
+                if (lc $confirm eq "n") {
+                    exit 0;
+                } elsif (lc $confirm eq "y") {
+                    last;
+                }
+            }
+        }
+        exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
+    } else {
+        print STDERR <<EOF;
+The program '$program' is not in your PATH. You can make it available in an
+ephemeral shell by typing:
+  nix-shell -p $package
+EOF
+    }
+} else {
+    if ($ENV{"NIX_AUTO_RUN"} // "") {
+        print STDERR "Select a package that provides '$program':\n";
+        for my $i (0 .. $len - 1) {
+            print STDERR "  [", $i + 1, "]: @$res[$i]->{package}\n";
+        }
+        my $choice = 0;
+        while (1) { # exec will break this loop
+            no warnings "numeric";
+            print STDERR "Your choice [1-${len}]: ";
+            # 0 can be invalid user input like non-number string
+            # so we start from 1
+            $choice = <STDIN> + 0;
+            if (1 <= $choice && $choice <= $len) {
+                exec("nix-shell", "-p", @$res[$choice - 1]->{package},
+                    "--run", shell_quote("exec", @ARGV));
+            }
+        }
+    } else {
+        print STDERR <<EOF;
+The program '$program' is not in your PATH. It is provided by several packages.
+You can make it available in an ephemeral shell by typing one of the following:
+EOF
+        print STDERR "  nix-shell -p $_->{package}\n" foreach @$res;
+    }
+}
+
+exit 127;
diff --git a/pkgs/by-name/co/command-not-found/package.nix b/pkgs/by-name/co/command-not-found/package.nix
new file mode 100644
index 000000000000..0186f0433474
--- /dev/null
+++ b/pkgs/by-name/co/command-not-found/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  replaceVarsWith,
+  perl,
+
+  path,
+  dbPath ? path + "/programs.sqlite",
+}:
+
+replaceVarsWith {
+  name = "command-not-found";
+
+  dir = "bin";
+  src = ./command-not-found.pl;
+  isExecutable = true;
+
+  replacements = {
+    perl = perl.withPackages (p: [
+      p.DBDSQLite
+      p.StringShellQuote
+    ]);
+  }
+  # If dbPath doesn't exist, we must not include it in the replacements.
+  # Otherwise, it will be forced and nix will throw an evaluation error.
+  // lib.optionalAttrs (builtins.pathExists dbPath) {
+    inherit dbPath;
+  };
+
+  passthru = {
+    inherit dbPath;
+  };
+
+  preBuild = lib.optionalString (!builtins.pathExists dbPath) ''
+    cat >&2 <<-EOF
+    ***
+    command-not-found requires the dbPath to be present.
+    If this message is shown, then the nixpkgs it is built with doesn't have
+    the programs database generated by hydra.
+    You can try using the hydra release tarballs instead.
+    ***
+    EOF
+    exit 1
+  '';
+
+  meta = {
+    description = "Show package for missing commands in shell.";
+    longDescription = ''
+      Provides suggestions of packages to install if the user
+      tries to run a missing command in a supported shell, namely Bash.
+      This is implemented using a SQLite database that maps program names to Nix
+      package names (e.g., "pdflatex" is mapped to "tetex").
+    '';
+    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/co/command-not-found";
+    license = lib.licenses.mit;
+    mainProgram = "command-not-found";
+    maintainers = [ lib.maintainers.leana8959 ];
+    hydraPlatforms = [ ];
+  };
+}
