From: "archfill" <uiyiuyiyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/1password-gui: add MCP server wrapper
Date: Thu, 02 Jul 2026 01:34:54 +0000
Message-ID: <537630.patch.3e00e6b92aa4@nixpkgs.nixlore.dev>
In-Reply-To: <537630@nixpkgs.nixlore.dev>
References: <537630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537630/commits/3e00e6b92aa450686881c4b998a8a1e2a012fb1b
X-GitHub-Login: archfill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1Password's Linux installer creates a dedicated onepassword-mcp group and marks the bundled MCP server setgid so the desktop app can validate local MCP clients via peer credentials.

Mirror that setup in the NixOS module with an opt-in canonical 1password-mcp wrapper, normalize the stable and beta package filenames, and patch the actual MCP server binary like the other Linux helpers.

Assisted-by: OpenAI Codex (GPT-5)
---
 nixos/modules/misc/ids.nix                |  1 +
 nixos/modules/programs/_1password-gui.nix | 12 ++++++++++++
 pkgs/by-name/_1/_1password-gui/linux.nix  | 19 +++++++++++++++++++
 3 files changed, 32 insertions(+)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 30278aa4fc41..b5b31c9ec0cd 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -733,6 +733,7 @@ in
 
       onepassword = 31001; # 1Password requires that its GID be larger than 1000
       onepassword-cli = 31002; # 1Password requires that its GID be larger than 1000
+      onepassword-mcp = 31003; # 1Password requires that its GID be larger than 1000
 
       users = 100;
       nixbld = 30000;
diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
index cc27e46fcc7d..619d15e22178 100644
--- a/nixos/modules/programs/_1password-gui.nix
+++ b/nixos/modules/programs/_1password-gui.nix
@@ -28,6 +28,8 @@ in
         '';
       };
 
+      mcpServer.enable = lib.mkEnableOption "the 1Password Environments local MCP server";
+
       package =
         lib.mkPackageOption pkgs "1Password GUI" {
           default = [ "_1password-gui" ];
@@ -45,6 +47,9 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     users.groups.onepassword.gid = config.ids.gids.onepassword;
+    users.groups.onepassword-mcp = lib.mkIf cfg.mcpServer.enable {
+      gid = config.ids.gids.onepassword-mcp;
+    };
 
     security.wrappers = {
       "1Password-BrowserSupport" = {
@@ -54,6 +59,13 @@ in
         setuid = false;
         setgid = true;
       };
+      "1password-mcp" = lib.mkIf cfg.mcpServer.enable {
+        source = "${cfg.package}/share/1password/1password-mcp";
+        owner = "root";
+        group = "onepassword-mcp";
+        setuid = false;
+        setgid = true;
+      };
     };
   };
 }
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index c2b1b4526021..0fb359dd11c0 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -124,9 +124,28 @@ stdenv.mkDerivation {
       # Icons
       cp -a resources/icons $out/share
 
+      mcpServer="$out/share/1password/1password-mcp"
+      legacyMcpServer="$out/share/1password/onepassword-mcp"
+
+      # Stable releases use 1password-mcp, while older beta releases still use
+      # onepassword-mcp. Normalize both variants to expose the canonical name,
+      # retain the legacy path, and patch the actual binary rather than a symlink.
+      if [[ -e "$mcpServer" ]]; then
+        mcpServerSource="$mcpServer"
+        [[ -e "$legacyMcpServer" ]] || ln -s 1password-mcp "$legacyMcpServer"
+      elif [[ -e "$legacyMcpServer" ]]; then
+        mcpServerSource="$legacyMcpServer"
+        ln -s onepassword-mcp "$mcpServer"
+      else
+        echo "1Password MCP server binary not found" >&2
+        exit 1
+      fi
+
       interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
       patchelf --set-interpreter $interp $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
+      patchelf --set-interpreter "$interp" "$mcpServerSource"
       patchelf --set-rpath ${rpath}:$out/share/1password $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
+      patchelf --set-rpath ${rpath}:$out/share/1password "$mcpServerSource"
       for file in $(find $out -type f -name \*.so\* ); do
         patchelf --set-rpath ${rpath}:$out/share/1password $file
       done
