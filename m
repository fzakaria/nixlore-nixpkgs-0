From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.mautrix-discord: fix
Date: Sat, 26 Jul 2025 20:33:41 +0000
Message-ID: <428693.patch.ee828cccfa37@nixpkgs.nixlore.dev>
In-Reply-To: <428693@nixpkgs.nixlore.dev>
References: <428693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428693/commits/ee828cccfa37c1ef1787655b57625994d556fbfa
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test runs netstat, it needs to be installed
---
 nixos/tests/matrix/mautrix-discord.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/matrix/mautrix-discord.nix b/nixos/tests/matrix/mautrix-discord.nix
index ebb296416fa1..2609005c0ccc 100644
--- a/nixos/tests/matrix/mautrix-discord.nix
+++ b/nixos/tests/matrix/mautrix-discord.nix
@@ -83,6 +83,10 @@ in
           8008
           8009
         ];
+
+        environment.systemPackages = [
+          pkgs.nettools
+        ];
       };
 
     client =
