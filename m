From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupg, nixos/gnupg: use upstream units
Date: Wed, 29 Jul 2026 06:31:09 +0000
Message-ID: <546974.patch.20d8a06402f7@nixpkgs.nixlore.dev>
In-Reply-To: <546974@nixpkgs.nixlore.dev>
References: <546974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546974/commits/20d8a06402f7f6c9867491f2bcb57e79a4ed030f
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gnupg.nix | 80 ++------------------------------
 pkgs/tools/security/gnupg/24.nix | 15 ++++++
 2 files changed, 20 insertions(+), 75 deletions(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index f78713ed8428..cb2cbe4db114 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -111,100 +111,30 @@ in
     environment.etc."gnupg/gpg-agent.conf".source =
       agentSettingsFormat.generate "gpg-agent.conf" cfg.agent.settings;
 
-    # This overrides the systemd user unit shipped with the gnupg package
-    systemd.user.services.gpg-agent = {
-      unitConfig = {
-        Description = "GnuPG cryptographic agent and passphrase cache";
-        Documentation = "man:gpg-agent(1)";
-        Requires = [ "sockets.target" ];
-      };
-      serviceConfig = {
-        ExecStart = "${cfg.package}/bin/gpg-agent --supervised";
-        ExecReload = "${cfg.package}/bin/gpgconf --reload gpg-agent";
-      };
-    };
+    systemd.packages = [ cfg.package ];
+
+    # This overrides the systemd user units shipped with the gnupg package
+    systemd.user.services.gpg-agent = { };
 
     systemd.user.sockets.gpg-agent = {
-      unitConfig = {
-        Description = "GnuPG cryptographic agent and passphrase cache";
-        Documentation = "man:gpg-agent(1)";
-      };
-      socketConfig = {
-        ListenStream = "%t/gnupg/S.gpg-agent";
-        FileDescriptorName = "std";
-        SocketMode = "0600";
-        DirectoryMode = "0700";
-      };
       wantedBy = [ "sockets.target" ];
     };
 
     systemd.user.sockets.gpg-agent-ssh = mkIf cfg.agent.enableSSHSupport {
-      unitConfig = {
-        Description = "GnuPG cryptographic agent (ssh-agent emulation)";
-        Documentation = "man:gpg-agent(1) man:ssh-add(1) man:ssh-agent(1) man:ssh(1)";
-      };
-      socketConfig = {
-        ListenStream = "%t/gnupg/S.gpg-agent.ssh";
-        FileDescriptorName = "ssh";
-        Service = "gpg-agent.service";
-        SocketMode = "0600";
-        DirectoryMode = "0700";
-      };
       wantedBy = [ "sockets.target" ];
     };
 
     systemd.user.sockets.gpg-agent-extra = mkIf cfg.agent.enableExtraSocket {
-      unitConfig = {
-        Description = "GnuPG cryptographic agent and passphrase cache (restricted)";
-        Documentation = "man:gpg-agent(1)";
-      };
-      socketConfig = {
-        ListenStream = "%t/gnupg/S.gpg-agent.extra";
-        FileDescriptorName = "extra";
-        Service = "gpg-agent.service";
-        SocketMode = "0600";
-        DirectoryMode = "0700";
-      };
       wantedBy = [ "sockets.target" ];
     };
 
     systemd.user.sockets.gpg-agent-browser = mkIf cfg.agent.enableBrowserSocket {
-      unitConfig = {
-        Description = "GnuPG cryptographic agent and passphrase cache (access for web browsers)";
-        Documentation = "man:gpg-agent(1)";
-      };
-      socketConfig = {
-        ListenStream = "%t/gnupg/S.gpg-agent.browser";
-        FileDescriptorName = "browser";
-        Service = "gpg-agent.service";
-        SocketMode = "0600";
-        DirectoryMode = "0700";
-      };
       wantedBy = [ "sockets.target" ];
     };
 
-    systemd.user.services.dirmngr = mkIf cfg.dirmngr.enable {
-      unitConfig = {
-        Description = "GnuPG network certificate management daemon";
-        Documentation = "man:dirmngr(8)";
-        Requires = "dirmngr.socket";
-      };
-      serviceConfig = {
-        ExecStart = "${cfg.package}/bin/dirmngr --supervised";
-        ExecReload = "${cfg.package}/bin/gpgconf --reload dirmngr";
-      };
-    };
+    systemd.user.services.dirmngr = mkIf cfg.dirmngr.enable { };
 
     systemd.user.sockets.dirmngr = mkIf cfg.dirmngr.enable {
-      unitConfig = {
-        Description = "GnuPG network certificate management daemon";
-        Documentation = "man:dirmngr(8)";
-      };
-      socketConfig = {
-        ListenStream = "%t/gnupg/S.dirmngr";
-        SocketMode = "0600";
-        DirectoryMode = "0700";
-      };
       wantedBy = [ "sockets.target" ];
     };
 
diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index fb361920c215..4b8113fa6116 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -31,6 +31,8 @@
   withTpm2Tss ? !stdenv.hostPlatform.isDarwin && !enableMinimal,
   tpm2-tss,
   nixosTests,
+  runtimeShell,
+  gawk,
 }:
 
 assert guiSupport -> !enableMinimal;
@@ -147,6 +149,17 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "hkps://keyserver.ubuntu.com"  "hkps://keys.openpgp.org"
       substituteInPlace doc/gnupg.info-1 doc/dirmngr.texi \
         --replace-fail "https://keyserver.ubuntu.com" "https://keys.openpgp.org"
+      # Patch executables' paths in services
+      substituteInPlace doc/examples/systemd-user/*.service \
+        --replace-fail "/usr/bin" "$out/bin"
+      substituteInPlace doc/examples/systemd-user/keyboxd.service \
+        --replace-fail "/usr/lib/gnupg" "$out/libexec"
+      substituteInPlace doc/examples/systemd-user/gpg-agent-ssh.socket \
+        --replace-fail "=sh" "=${runtimeShell}" \
+        --replace-fail "gpgconf" "$out/bin/gpgconf" \
+        --replace-fail "awk" "${lib.getExe gawk}"
+      substituteInPlace doc/examples/systemd-user/gpg-agent.service \
+        --replace-fail "gpg-agent.socket" "sockets.target"
     ''
     + lib.optionalString (stdenv.hostPlatform.isLinux && withPcsc) ''
       sed -i 's,"libpcsclite\.so[^"]*","${lib.getLib pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
@@ -196,6 +209,8 @@ stdenv.mkDerivation (finalAttrs: {
           if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
           ln -s $f $out/bin/$(basename $f)
         done
+
+        install -Dm644 -t $out/lib/systemd/user doc/examples/systemd-user/*.{service,socket}
       '';
 
   enableParallelBuilding = true;
