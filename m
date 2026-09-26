From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/51] nixosTests.paperclip: pass hire verification for the remote gateway
Date: Sat, 26 Sep 2026 21:01:13 +0000
Message-ID: <567242.patch.3e9ab0ec68f6@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/3e9ab0ec68f613b436c16068f63ee348893e3bec
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updated application verifies each hired agent with its adapter's
environment test. That test rejects a remote plain-HTTP Hermes gateway,
even with the insecure escape hatch, and probes /health. Serve /health
from the fake gateway, and reach the separate worker VM through a
loopback forward on the controller instead of the escape hatch.
---
 nixos/tests/paperclip.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index 9fe8feea2fb4..6a943da49735 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -131,6 +131,9 @@ let
                 return
             if not self.authorized():
                 return
+            if self.path == "/health":
+                self.send_json(200, {"status": "ok"})
+                return
             if self.path == "/v1/capabilities":
                 self.send_json(200, {"features": {"runs_execution_context": {
                     "version": 1, "mode": "precondition", "backends": ["local"],
@@ -246,9 +249,8 @@ in
                 name = "Remote worker";
                 adapterType = "hermes_gateway";
                 adapterConfig = {
-                  apiBaseUrl = "http://worker:8642";
+                  apiBaseUrl = "http://127.0.0.1:8642";
                   paperclipApiUrl = "http://controller:3115";
-                  dangerouslyAllowInsecureRemoteHttp = true;
                   waitForJobs = true;
                 };
               };
@@ -256,6 +258,13 @@ in
             };
           };
         };
+        # Hire verification refuses remote plain HTTP even with the escape hatch.
+        # Reach the separate worker VM through a loopback forward instead.
+        systemd.services.hermes-gateway-forward = {
+          wantedBy = [ "multi-user.target" ];
+          before = [ "paperclip-control.service" ];
+          serviceConfig.ExecStart = "${pkgs.socat}/bin/socat TCP-LISTEN:8642,bind=127.0.0.1,fork,reuseaddr TCP:worker:8642";
+        };
         systemd.services.paperclip-control.serviceConfig.Restart = lib.mkForce "no";
         # Startup recovery and explicit Stop own this deterministic journey.
         # Keep a periodic sweep from racing the final verified-stop assertion.
