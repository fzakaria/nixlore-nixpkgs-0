From: "Mike Kusold" <git@mikekusold.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fixup! nixos/tailscale-service: init Tailscale Service configuration module
Date: Thu, 27 Nov 2025 06:44:21 +0000
Message-ID: <465512.patch.b63587b4e232@nixpkgs.nixlore.dev>
In-Reply-To: <465512@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512/commits/b63587b4e2323150ceb35cc191b1af119b193521
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/tailscale-services.nix         | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale-services.nix b/nixos/modules/services/networking/tailscale-services.nix
index e6c70bd2ac6b..dd8502ef3174 100644
--- a/nixos/modules/services/networking/tailscale-services.nix
+++ b/nixos/modules/services/networking/tailscale-services.nix
@@ -69,9 +69,11 @@ let
     pkgs.writeShellScript "tailscale-service-${serviceName}" ''
       set -e
 
-      # Wait for tailscaled to be ready
+      # Wait for tailscaled to be ready with exponential backoff
       echo "Waiting for tailscaled to be ready..."
-      for i in {1..30}; do
+      max_wait_attempts=15
+      wait_attempt=1
+      while [ $wait_attempt -le $max_wait_attempts ]; do
         if ${tailscaleBin} status --json >/dev/null 2>&1; then
           STATE=$(${tailscaleBin} status --json | ${pkgs.jq}/bin/jq -r '.BackendState')
           if [ "$STATE" = "Running" ]; then
@@ -79,11 +81,20 @@ let
             break
           fi
         fi
-        if [ $i -eq 30 ]; then
-          echo "Timeout waiting for tailscaled to be ready."
+
+        if [ $wait_attempt -eq $max_wait_attempts ]; then
+          echo "Timeout waiting for tailscaled to be ready after $max_wait_attempts attempts."
           exit 1
         fi
-        sleep 1
+
+        # Exponential backoff: 2^(attempt-1) seconds, capped at 16 seconds
+        delay=$((2 ** ($wait_attempt - 1)))
+        if [ $delay -gt 16 ]; then
+          delay=16
+        fi
+        echo "Tailscaled not ready, waiting $delay seconds (attempt $wait_attempt/$max_wait_attempts)..."
+        sleep $delay
+        wait_attempt=$((wait_attempt + 1))
       done
 
       # Function to run a command with retry on etag conflicts
