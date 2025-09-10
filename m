From: "wrrrzr" <wozrer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/readline: init
Date: Wed, 10 Sep 2025 15:17:10 +0000
Message-ID: <441801.patch.0fd47af093d5@nixpkgs.nixlore.dev>
In-Reply-To: <441801@nixpkgs.nixlore.dev>
References: <441801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441801/commits/0fd47af093d5cc93309845058afec643039deb57
X-GitHub-Login: wrrrzr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/bash/bash.nix          |   4 -
 nixos/modules/programs/bash/inputrc           |  37 -----
 nixos/modules/programs/readline.nix           | 135 ++++++++++++++++++
 5 files changed, 138 insertions(+), 41 deletions(-)
 delete mode 100644 nixos/modules/programs/bash/inputrc
 create mode 100644 nixos/modules/programs/readline.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index a577291b54c1..c2b7cd4251b0 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -20,6 +20,8 @@
 
 - [reaction](https://reaction.ppom.me/), a daemon that scans program outputs for repeated patterns, and takes action. A common usage is to scan ssh and webserver logs, and to ban hosts that cause multiple authentication errors. A modern alternative to fail2ban. Available as [services.reaction](#opt-services.reaction.enable).
 
+- [readline](https://www.gnu.org/software/readline/), GNU readline library for reading cli input. Available as [programs.readline](#opt-programs.readline.enable).
+
 - [qui](https://github.com/autobrr/qui), a modern alternative webUI for qBittorrent, with multi-instance support. Written in Go/React. Available as [services.qui](#opt-services.qui.enable).
 
 - [LibreChat](https://www.librechat.ai/), open-source self-hostable ChatGPT clone with Agents and RAG APIs. Available as [services.librechat](#opt-services.librechat.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dc8c2560c94a..edccb5a06f5c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -299,6 +299,7 @@
   ./programs/qgroundcontrol.nix
   ./programs/qt5ct.nix
   ./programs/quark-goldleaf.nix
+  ./programs/readline.nix
   ./programs/regreet.nix
   ./programs/rog-control-center.nix
   ./programs/rush.nix
diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 526f89a00c6a..6441c541cb54 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -217,10 +217,6 @@ in
       fi
     '';
 
-    # Configuration for readline in bash. We use "option default"
-    # priority to allow user override using both .text and .source.
-    environment.etc.inputrc.source = lib.mkOptionDefault ./inputrc;
-
     users.defaultUserShell = lib.mkDefault pkgs.bashInteractive;
 
     environment.pathsToLink = lib.optionals cfg.completion.enable [
diff --git a/nixos/modules/programs/bash/inputrc b/nixos/modules/programs/bash/inputrc
deleted file mode 100644
index f339eb649ed8..000000000000
--- a/nixos/modules/programs/bash/inputrc
+++ /dev/null
@@ -1,37 +0,0 @@
-# inputrc borrowed from CentOS (RHEL).
-
-set bell-style none
-
-set meta-flag on
-set input-meta on
-set convert-meta off
-set output-meta on
-set colored-stats on
-
-#set mark-symlinked-directories on
-
-$if mode=emacs
-
-# for linux console and RH/Debian xterm
-"\e[1~": beginning-of-line
-"\e[4~": end-of-line
-"\e[5~": beginning-of-history
-"\e[6~": end-of-history
-"\e[3~": delete-char
-"\e[2~": quoted-insert
-"\e[5C": forward-word
-"\e[5D": backward-word
-"\e[1;5C": forward-word
-"\e[1;5D": backward-word
-
-# for rxvt
-"\e[8~": end-of-line
-
-# for non RH/Debian xterm, can't hurt for RH/DEbian xterm
-"\eOH": beginning-of-line
-"\eOF": end-of-line
-
-# for freebsd console
-"\e[H": beginning-of-line
-"\e[F": end-of-line
-$endif
diff --git a/nixos/modules/programs/readline.nix b/nixos/modules/programs/readline.nix
new file mode 100644
index 000000000000..3acc99ee1884
--- /dev/null
+++ b/nixos/modules/programs/readline.nix
@@ -0,0 +1,135 @@
+{ config, lib, ... }:
+
+let
+  cfg = config.programs.readline;
+
+  mkSetVariableStr =
+    n: v:
+    let
+      mkValueStr =
+        v:
+        if v == true then
+          "on"
+        else if v == false then
+          "off"
+        else if lib.isInt v then
+          toString v
+        else if lib.isString v then
+          v
+        else
+          abort "values ${lib.toPretty v} is of unsupported type";
+    in
+    "set ${n} ${mkValueStr v}";
+
+  mkBindingStr =
+    k: v:
+    let
+      isKeynameNotKeyseq =
+        k:
+        builtins.elem (builtins.head (lib.splitString "-" (lib.toLower k))) [
+          "control"
+          "meta"
+        ];
+    in
+    if isKeynameNotKeyseq k then "${k}: ${v}" else ''"${k}": ${v}'';
+
+  finalConfig =
+    let
+      configStr = lib.concatStringsSep "\n" (
+        lib.mapAttrsToList mkSetVariableStr cfg.variables ++ lib.mapAttrsToList mkBindingStr cfg.bindings
+      );
+    in
+    ''
+      ${lib.optionalString cfg.rhel rhelConfig}
+      ${configStr}
+      ${cfg.extraConfig}
+    '';
+
+  rhelConfig = ''
+    # inputrc borrowed from CentOS (RHEL).
+
+    set bell-style none
+
+    set meta-flag on
+    set input-meta on
+    set convert-meta off
+    set output-meta on
+    set colored-stats on
+
+    $if mode=emacs
+
+    # for linux console and RH/Debian xterm
+    "\e[1~": beginning-of-line
+    "\e[4~": end-of-line
+    "\e[5~": beginning-of-history
+    "\e[6~": end-of-history
+    "\e[3~": delete-char
+    "\e[2~": quoted-insert
+    "\e[5C": forward-word
+    "\e[5D": backward-word
+    "\e[1;5C": forward-word
+    "\e[1;5D": backward-word
+
+    # for rxvt
+    "\e[8~": end-of-line
+
+    # for non RH/Debian xterm, can't hurt for RH/DEbian xterm
+    "\eOH": beginning-of-line
+    "\eOF": end-of-line
+
+    # for freebsd console
+    "\e[H": beginning-of-line
+    "\e[F": end-of-line
+    $endif
+  '';
+in
+{
+  options.programs.readline = {
+    enable = lib.mkEnableOption "readline" // {
+      # defaults to one to preserve backwards compatibility
+      default = true;
+    };
+
+    bindings = lib.mkOption {
+      default = { };
+      type = with lib.types; attrsOf str;
+      example = lib.literalExpression ''
+        { "\\C-h" = "backward-kill-word"; }
+      '';
+      description = "Readline bindings.";
+    };
+
+    variables = lib.mkOption {
+      type = with lib.types; attrsOf (either str (either int bool));
+      default = { };
+      example = {
+        expand-tilde = true;
+      };
+      description = ''
+        Readline customization variable assignments.
+      '';
+    };
+
+    rhel = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      example = false;
+      description = "Use borrowed from CentOS config.";
+    };
+
+    extraConfig = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      description = ''
+        Configuration lines appended unchanged to the end of the
+        {file}`/etc/inputrc` file.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.etc.inputrc.text = finalConfig;
+  };
+
+  meta.maintainers = with lib.maintainers; [ wozrer ];
+}
