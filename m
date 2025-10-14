From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/gonic: unharden memory for new wasm libs
Date: Tue, 14 Oct 2025 10:17:00 +0000
Message-ID: <451920.patch.c31c0bbb70a7@nixpkgs.nixlore.dev>
In-Reply-To: <451920@nixpkgs.nixlore.dev>
References: <451920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451920/commits/c31c0bbb70a7199bf104bd9b65961d08236d3cfd
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/gonic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
index 800c08b13879..30b1f91ce7eb 100644
--- a/nixos/modules/services/audio/gonic.nix
+++ b/nixos/modules/services/audio/gonic.nix
@@ -94,7 +94,6 @@ in
         ];
         RestrictRealtime = true;
         LockPersonality = true;
-        MemoryDenyWriteExecute = true;
         UMask = "0066";
         ProtectHostname = true;
       };
