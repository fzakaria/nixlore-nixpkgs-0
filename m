From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mosh: add timeout configuration options
Date: Thu, 30 Apr 2026 13:39:36 +0000
Message-ID: <515070.patch.e1da057f3698@nixpkgs.nixlore.dev>
In-Reply-To: <515070@nixpkgs.nixlore.dev>
References: <515070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515070/commits/e1da057f3698f6b13acaa94970b1560ca5901950
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/mosh.nix | 36 +++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/nixos/modules/programs/mosh.nix b/nixos/modules/programs/mosh.nix
index e31a2f55175f..1448f1a366ba 100644
--- a/nixos/modules/programs/mosh.nix
+++ b/nixos/modules/programs/mosh.nix
@@ -27,6 +27,38 @@ in
       '';
       default = true;
     };
+    networkTimeout = lib.mkOption {
+      description = ''
+        How long (in seconds) `mosh-server` will wait to receive an update from
+        the client before exiting.  Since `mosh` is very useful for mobile
+        clients with intermittent operation and connectivity, its authors
+        suggest setting this variable to a high value, such as 604800 (one
+        week) or 3592000 (30 days).  Otherwise, `mosh-server` will wait
+        indefinitely for a client to reappear.  This is somewhat similar to the
+        `TMOUT` variable found in many Bourne shells.  However, it is not a
+        login-session inactivity timeout; it only applies to network
+        connectivity.
+      '';
+      default = null;
+      type = lib.types.nullOr lib.types.numbers.positive;
+      example = 604800;
+    };
+    signalTimeout = lib.mkOption {
+      description = ''
+        How long (in seconds) `mosh-server` will ignore `SIGUSR1` while waiting
+        to receive an update from the client.  Otherwise, `SIGUSR1` will always
+        terminate `mosh-server`.  Users and administrators may implement
+        scripts to clean up disconnected Mosh sessions.  With this variable
+        set, a user or administrator can issue
+
+            $ pkill -SIGUSR1 mosh-server
+
+        to kill disconnected sessions without killing connected login sessions.
+      '';
+      default = null;
+      type = lib.types.nullOr lib.types.numbers.positive;
+      example = 60;
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -44,6 +76,10 @@ in
         setgid = true;
       };
     };
+    environment.sessionVariables = {
+      MOSH_SERVER_NETWORK_TMOUT = cfg.networkTimeout;
+      MOSH_SERVER_SIGNAL_TMOUT = cfg.signalTimeout;
+    };
   };
 
   meta.maintainers = [ lib.maintainers.me-and ];
