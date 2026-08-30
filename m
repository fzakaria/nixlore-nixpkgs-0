From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/elk: init
Date: Sun, 30 Aug 2026 10:52:16 +0000
Message-ID: <557977.patch.af7d4e258350@nixpkgs.nixlore.dev>
In-Reply-To: <557977@nixpkgs.nixlore.dev>
References: <557977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557977/commits/af7d4e2583506835a448aefc1be78ef9db873285
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/web-apps/elk.nix    | 65 +++++++++++++++++++++++++++++++++
 pkgs/by-name/el/elk/package.nix |  8 +++-
 3 files changed, 73 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/web-apps/elk.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a446bad2b517..5341bbca03a6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -591,6 +591,7 @@ in
   echoip = runTest ./echoip.nix;
   ejabberd = runTest ./xmpp/ejabberd.nix;
   elk = handleTestOn [ "x86_64-linux" ] ./elk.nix { };
+  elk-zone = runTest ./web-apps/elk.nix;
   emacs-daemon = runTest ./emacs-daemon.nix;
   endlessh = runTest ./endlessh.nix;
   endlessh-go = runTest ./endlessh-go.nix;
diff --git a/nixos/tests/web-apps/elk.nix b/nixos/tests/web-apps/elk.nix
new file mode 100644
index 000000000000..02c7d4f03575
--- /dev/null
+++ b/nixos/tests/web-apps/elk.nix
@@ -0,0 +1,65 @@
+{ lib, ... }:
+{
+  name = "elk-zone";
+
+  meta.maintainers = with lib.maintainers; [ onny ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.elk = {
+        enable = true;
+        settings.NUXT_ADMIN_KEY = "test-key";
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("elk.service")
+    machine.wait_for_open_port(3000)
+
+    # The pre-rendered web client is served.
+    machine.succeed(
+        "curl --fail --silent http://localhost:3000/"
+        " | grep -F 'id=\"__nuxt\"'"
+    )
+    machine.succeed(
+        "curl --fail --silent http://localhost:3000/"
+        " | grep -F 'og:title\" content=\"Elk\"'"
+    )
+
+    # Static assets are served with a sensible content type.
+    machine.succeed(
+        "curl --fail --silent --head http://localhost:3000/manifest-en-US.webmanifest"
+        " | grep -Fi 'content-type: application/manifest+json'"
+    )
+
+    # nuxt-security is wired up.
+    machine.succeed(
+        "curl --fail --silent --head http://localhost:3000/"
+        " | grep -Fi 'content-security-policy:'"
+    )
+
+    # Settings are passed to the server process.
+    machine.succeed(
+        "systemctl show elk.service --property=Environment"
+        " | grep -F 'NUXT_ADMIN_KEY=test-key'"
+    )
+
+    # The list of logged-in servers is read from the file system storage in
+    # the state directory, which has to be picked up from the settings.
+    machine.succeed(
+        "mkdir -p /var/lib/elk/v4/example.social"
+        " && echo '{}' > /var/lib/elk/v4/example.social/token.json"
+    )
+    machine.succeed(
+        "curl --fail --silent http://localhost:3000/api/list-servers"
+        " | grep -F 'example.social'"
+    )
+
+    # The admin endpoint is protected by the admin key from the settings.
+    machine.succeed(
+        "curl --fail --silent 'http://localhost:3000/api/example.social/clear?key=wrong'"
+        " | grep -F '\"error\":\"incorrect key\"'"
+    )
+  '';
+}
diff --git a/pkgs/by-name/el/elk/package.nix b/pkgs/by-name/el/elk/package.nix
index 7d4d8bbd15cd..a7e8ca6a94dc 100644
--- a/pkgs/by-name/el/elk/package.nix
+++ b/pkgs/by-name/el/elk/package.nix
@@ -9,6 +9,7 @@
   stdenvNoCC,
   pnpmBuildHook,
   makeWrapper,
+  nixosTests,
 }:
 let
   pnpm = pnpm_11;
@@ -85,7 +86,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) elk-zone;
+    };
+  };
 
   meta = {
     description = "Nimble Mastodon web client";
