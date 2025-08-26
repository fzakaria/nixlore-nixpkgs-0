From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/gotenberg: allow another syscall which caused a coredump while doing further testing
Date: Tue, 26 Aug 2025 15:15:14 +0000
Message-ID: <437143.patch.cb12d1512442@nixpkgs.nixlore.dev>
In-Reply-To: <437143@nixpkgs.nixlore.dev>
References: <437143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437143/commits/cb12d1512442e1acf979ced0f59e83b07eb00117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gotenberg.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
index de8c7805673c..e9a6388b970b 100644
--- a/nixos/modules/services/misc/gotenberg.nix
+++ b/nixos/modules/services/misc/gotenberg.nix
@@ -342,6 +342,7 @@ in
           "@system-service"
           "@chown"
           "@pkey" # required by chromium or it crashes
+          "mincore"
         ];
         SystemCallArchitectures = "native";
 
