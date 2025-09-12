From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.vscode-remote-ssh: drop
Date: Fri, 12 Sep 2025 17:53:55 +0000
Message-ID: <442430.patch.d8919ff67ec4@nixpkgs.nixlore.dev>
In-Reply-To: <442430@nixpkgs.nixlore.dev>
References: <442430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442430/commits/d8919ff67ec481e5b152049c70a1d6c8a0c4dbcf
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't pass and hasn't done so since [its introduction](https://github.com/NixOS/nixpkgs/pull/243500#issuecomment-1636642197).
Better no test than one which doesn't do what it says on the tin.
There are existing and passing vscodium tests.
---
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/vscode-remote-ssh.nix             | 167 ------------------
 .../ms-vscode-remote.remote-ssh/default.nix   |   4 -
 pkgs/applications/editors/vscode/vscode.nix   |   2 -
 4 files changed, 174 deletions(-)
 delete mode 100644 nixos/tests/vscode-remote-ssh.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 46fa3160cb69..371ccfc574e6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1580,7 +1580,6 @@ in
   vikunja = runTest ./vikunja.nix;
   virtualbox = handleTestOn [ "x86_64-linux" ] ./virtualbox.nix { };
   vm-variant = handleTest ./vm-variant.nix { };
-  vscode-remote-ssh = handleTestOn [ "x86_64-linux" ] ./vscode-remote-ssh.nix { };
   vscodium = import ./vscodium.nix { inherit runTest; };
   vsftpd = runTest ./vsftpd.nix;
   waagent = runTest ./waagent.nix;
diff --git a/nixos/tests/vscode-remote-ssh.nix b/nixos/tests/vscode-remote-ssh.nix
deleted file mode 100644
index 3ceaba967fa6..000000000000
--- a/nixos/tests/vscode-remote-ssh.nix
+++ /dev/null
@@ -1,167 +0,0 @@
-import ./make-test-python.nix (
-  { lib, ... }@args:
-  let
-    pkgs = args.pkgs.extend (
-      self: super: {
-        stdenv = super.stdenv.override {
-          config = super.config // {
-            allowUnfreePredicate =
-              pkg:
-              builtins.elem (lib.getName pkg) [
-                "vscode"
-                "vscode-with-extensions"
-                "vscode-extension-ms-vscode-remote-remote-ssh"
-              ];
-          };
-        };
-      }
-    );
-
-    inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
-
-    inherit (pkgs.vscode.passthru) rev vscodeServer;
-  in
-  {
-    name = "vscode-remote-ssh";
-
-    meta = {
-      maintainers = [ ];
-      timeout = 600;
-    };
-
-    nodes =
-      let
-        serverAddress = "192.168.0.2";
-        clientAddress = "192.168.0.1";
-      in
-      {
-        server =
-          { ... }:
-          {
-            networking.interfaces.eth1.ipv4.addresses = [
-              {
-                address = serverAddress;
-                prefixLength = 24;
-              }
-            ];
-            services.openssh.enable = true;
-            users.users.root.openssh.authorizedKeys.keys = [ snakeOilPublicKey ];
-            virtualisation.additionalPaths = with pkgs; [
-              patchelf
-              bintools
-              (lib.getLib stdenv.cc.cc)
-            ];
-          };
-        client =
-          { ... }:
-          {
-            imports = [
-              ./common/x11.nix
-              ./common/user-account.nix
-            ];
-            networking.interfaces.eth1.ipv4.addresses = [
-              {
-                address = clientAddress;
-                prefixLength = 24;
-              }
-            ];
-            networking.hosts.${serverAddress} = [ "server" ];
-            test-support.displayManager.auto.user = "alice";
-            environment.systemPackages = [
-              (pkgs.vscode-with-extensions.override {
-                vscodeExtensions = [
-                  pkgs.vscode-extensions.ms-vscode-remote.remote-ssh
-                ];
-              })
-            ];
-          };
-      };
-
-    enableOCR = true;
-
-    testScript =
-      let
-        jq = "${pkgs.jq}/bin/jq";
-
-        sshConfig = builtins.toFile "ssh.conf" ''
-          UserKnownHostsFile=/dev/null
-          StrictHostKeyChecking=no
-        '';
-
-        vscodeConfig = builtins.toFile "settings.json" ''
-          {
-            "window.zoomLevel": 1,
-            "security.workspace.trust.startupPrompt": "always"
-          }
-        '';
-      in
-      ''
-        def connect_with_remote_ssh(screenshot, should_succeed):
-          print(f"connect_with_remote_ssh({screenshot=}, {should_succeed=})")
-
-          if server.execute("test -d ~/.vscode-server")[0] == 0:
-            server.succeed("rm -r ~/.vscode-server")
-
-          server.succeed("mkdir -p ~/.vscode-server/bin")
-          server.succeed("cp -r ${vscodeServer} ~/.vscode-server/bin/${rev}")
-
-          client.succeed("sudo -u alice code --remote=ssh-remote+root@server /root")
-          client.wait_for_window("Visual Studio Code")
-
-          if should_succeed:
-            ocr_text = "Do you trust"
-          else:
-            ocr_text = "Could not establish connection"
-          client.wait_for_text(ocr_text)
-          client.screenshot(screenshot)
-
-          if should_succeed:
-            # Press the Don't Trust button
-            client.send_key("tab")
-            client.send_key("tab")
-            client.send_key("tab")
-            client.send_key("\n")
-          else:
-            # Close the error dialog
-            client.send_key("esc")
-
-          # Don't send Ctrl-q too quickly otherwise it might not get sent to VS Code
-          client.sleep(1)
-          client.send_key("ctrl-q")
-          client.wait_until_fails("pidof code")
-
-
-        start_all()
-        server.wait_for_open_port(22)
-
-        VSCODE_COMMIT = server.execute("${jq} -r .commit ${pkgs.vscode}/lib/vscode/resources/app/product.json")[1].rstrip()
-        SERVER_COMMIT = server.execute("${jq} -r .commit ${vscodeServer}/product.json")[1].rstrip()
-
-        print(f"{VSCODE_COMMIT=} {SERVER_COMMIT=}")
-        assert VSCODE_COMMIT == SERVER_COMMIT, "VSCODE_COMMIT and SERVER_COMMIT do not match"
-
-        client.wait_until_succeeds("ping -c1 server")
-        client.succeed("sudo -u alice mkdir ~alice/.ssh")
-        client.succeed("sudo -u alice install -Dm 600 ${snakeOilPrivateKey} ~alice/.ssh/id_ecdsa")
-        client.succeed("sudo -u alice install ${sshConfig} ~alice/.ssh/config")
-        client.succeed("sudo -u alice install -Dm 644 ${vscodeConfig} ~alice/.config/Code/User/settings.json")
-
-        client.wait_for_x()
-        client.wait_for_file("~alice/.Xauthority")
-        client.succeed("xauth merge ~alice/.Xauthority")
-        # Move the mouse out of the way
-        client.succeed("${pkgs.xdotool}/bin/xdotool mousemove 0 0")
-
-        with subtest("fails to connect when nixpkgs isn't available"):
-          server.fail("nix-build '<nixpkgs>' -A hello")
-          connect_with_remote_ssh(screenshot="no_node_installed", should_succeed=False)
-          server.succeed("test -e ~/.vscode-server/bin/${rev}/node")
-          server.fail("~/.vscode-server/bin/${rev}/node -v")
-
-        with subtest("connects when server can patch Node"):
-          server.succeed("mkdir -p /nix/var/nix/profiles/per-user/root/channels")
-          server.succeed("ln -s ${pkgs.path} /nix/var/nix/profiles/per-user/root/channels/nixos")
-          connect_with_remote_ssh(screenshot="build_node_with_nix", should_succeed=True)
-      '';
-  }
-)
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
index 2a9fe44e1c98..7774a0f38c32 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
@@ -93,10 +93,6 @@ buildVscodeMarketplaceExtension {
       --replace '# Start the server\n' '${patch}'
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) vscode-remote-ssh;
-  };
-
   meta = {
     description = "Use any remote machine with a SSH server as your development environment";
     license = lib.licenses.unfree;
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 4a09cbb4c1e1..a01119c0c1ba 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -87,8 +87,6 @@ callPackage ./generic.nix {
     stdenv = stdenvNoCC;
   };
 
-  tests = { inherit (nixosTests) vscode-remote-ssh; };
-
   updateScript = ./update-vscode.sh;
 
   # Editing the `code` binary within the app bundle causes the bundle's signature
