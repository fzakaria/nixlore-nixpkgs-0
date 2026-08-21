From: "Carson Full" <carson@full.family>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] klipper-flash: trim config line before matching
Date: Fri, 21 Aug 2026 03:45:20 +0000
Message-ID: <554913.patch.602e3e64f0ec@nixpkgs.nixlore.dev>
In-Reply-To: <554913@nixpkgs.nixlore.dev>
References: <554913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554913/commits/602e3e64f0ecf170e67de5356fa04d7e6b09b9e6
X-GitHub-Login: CarsonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/klipper-flash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
index 3da22fbb448f..f96e89af93ef 100644
--- a/pkgs/servers/klipper/klipper-flash.nix
+++ b/pkgs/servers/klipper/klipper-flash.nix
@@ -18,7 +18,7 @@ let
     with builtins;
     let
       lines = lib.splitString "\n" (readFile firmwareConfig);
-      matchLine = line: match ''${field}="([a-zA-Z0-9_]+)".*'' line;
+      matchLine = line: match ''${field}="([a-zA-Z0-9_]+)".*'' (lib.trim line);
       matched = lib.findFirst (line: matchLine line != null) null lines;
     in
     if matched != null then head (matchLine matched) else null;
