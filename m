From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tuwunel: set systemd service type to notify
Date: Wed, 21 Jan 2026 16:51:55 +0000
Message-ID: <482347.patch.ac2a607d711c@nixpkgs.nixlore.dev>
In-Reply-To: <482347@nixpkgs.nixlore.dev>
References: <482347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482347/commits/ac2a607d711c840b83e22b4e5db00e475444f267
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tuwunel uses service manager notification to signal readiness and allow
configuration reloading.
---
 nixos/modules/services/matrix/tuwunel.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
index b3a66017734c..1c760c6293cb 100644
--- a/nixos/modules/services/matrix/tuwunel.nix
+++ b/nixos/modules/services/matrix/tuwunel.nix
@@ -216,6 +216,8 @@ in
       startLimitBurst = 5;
       startLimitIntervalSec = 60;
       serviceConfig = {
+        Type = "notify";
+
         DynamicUser = true;
         User = cfg.user;
         Group = cfg.group;
