From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncplay: fix buffered output
Date: Mon, 12 Jan 2026 01:02:24 +0000
Message-ID: <479195.patch.b4f00ca888f0@nixpkgs.nixlore.dev>
In-Reply-To: <479195@nixpkgs.nixlore.dev>
References: <479195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479195/commits/b4f00ca888f08ecc761e16815499bb45d9c65457
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncplay.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
index 72b6fc3a1bc3..62cd1d9a3e64 100644
--- a/nixos/modules/services/networking/syncplay.nix
+++ b/nixos/modules/services/networking/syncplay.nix
@@ -328,6 +328,8 @@ in
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
 
+      environment.PYTHONUNBUFFERED = "1";
+
       serviceConfig = {
         DynamicUser = true;
         StateDirectory = "syncplay";
