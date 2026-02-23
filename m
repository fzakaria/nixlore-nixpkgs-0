From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: reduce visible process scope to cgroup
Date: Mon, 23 Feb 2026 15:20:56 +0000
Message-ID: <493361.patch.4066e495b581@nixpkgs.nixlore.dev>
In-Reply-To: <493361@nixpkgs.nixlore.dev>
References: <493361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493361/commits/4066e495b581e7feeef3eace5a57347320cd545b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frigate exposes process metrics using the psutil library and previously
saw all system processes. Reducing the scope to the unit cgroup mimics
the effects upstream gets via its OCI container usage.
---
 nixos/modules/services/video/frigate.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 07b4e7e4cdd1..de418521c3c9 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -759,6 +759,9 @@ in
 
         # Sockets/IPC
         RuntimeDirectory = "frigate";
+
+        # Reduce visible process scope to cgroup
+        ProtectProc = "invisible";
       };
     };
   };
