From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/services/continuwuity: actually use sd-notify
Date: Mon, 26 Jan 2026 17:21:12 +0000
Message-ID: <484085.patch.3860ef470611@nixpkgs.nixlore.dev>
In-Reply-To: <484085@nixpkgs.nixlore.dev>
References: <484085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484085/commits/3860ef470611358a2d5ba20c243ef9c996757847
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39e04fa1d5f5a2b234a49533949869e8eba752d2)
---
 nixos/modules/services/matrix/continuwuity.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/matrix/continuwuity.nix b/nixos/modules/services/matrix/continuwuity.nix
index b1aaae05cc39..7651080c91d1 100644
--- a/nixos/modules/services/matrix/continuwuity.nix
+++ b/nixos/modules/services/matrix/continuwuity.nix
@@ -216,6 +216,8 @@ in
       startLimitBurst = 5;
       startLimitIntervalSec = 60;
       serviceConfig = {
+        Type = "notify";
+
         DynamicUser = true;
         User = cfg.user;
         Group = cfg.group;
