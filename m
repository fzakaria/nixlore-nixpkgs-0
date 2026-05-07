From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/home-assistant: add go2rtc to path when it is required
Date: Thu, 07 May 2026 15:05:56 +0000
Message-ID: <517718.patch.bbb41edb4fd2@nixpkgs.nixlore.dev>
In-Reply-To: <517718@nixpkgs.nixlore.dev>
References: <517718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517718/commits/bbb41edb4fd2df6e921068e0df3851461ec988e3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/home-assistant.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index e5ff8b733ee6..32a448adcdb4 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -982,7 +982,8 @@ in
           UMask = "0077";
         };
       path =
-        lib.optional (useComponent "picotts") pkgs.picotts
+        lib.optional (useComponent "go2rtc") pkgs.go2rtc
+        ++ lib.optional (useComponent "picotts") pkgs.picotts
         ++ lib.optional (any useComponent componentsUsingPing) pkgs.unixtools.ping;
     };
 
