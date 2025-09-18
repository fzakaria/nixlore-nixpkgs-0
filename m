From: "jolheiser" <git@jolheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/legit: add git to service path
Date: Thu, 18 Sep 2025 19:33:59 +0000
Message-ID: <444100.patch.fcc4c3e67196@nixpkgs.nixlore.dev>
In-Reply-To: <444100@nixpkgs.nixlore.dev>
References: <444100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444100/commits/fcc4c3e67196851c8cb840a3010eecebc29739f0
X-GitHub-Login: jolheiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certain parts of the legit router shell out to the git binary for operations.

Signed-off-by: jolheiser <git@jolheiser.com>
---
 nixos/modules/services/networking/legit.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/legit.nix b/nixos/modules/services/networking/legit.nix
index 2a4024a9fd28..e7a692557e5e 100644
--- a/nixos/modules/services/networking/legit.nix
+++ b/nixos/modules/services/networking/legit.nix
@@ -142,6 +142,7 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ configFile ];
+      path = [ pkgs.git ];
 
       serviceConfig = {
         Type = "simple";
