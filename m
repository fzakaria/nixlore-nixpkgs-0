From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/shelfmark: remove syscall filter
Date: Wed, 01 Apr 2026 21:20:16 +0000
Message-ID: <505822.patch.b9e780129f23@nixpkgs.nixlore.dev>
In-Reply-To: <505822@nixpkgs.nixlore.dev>
References: <505822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505822/commits/b9e780129f231952086d4f307ea609398530d878
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for chromium to do its thing
---
 nixos/modules/services/misc/shelfmark.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/services/misc/shelfmark.nix b/nixos/modules/services/misc/shelfmark.nix
index ebdaf812dbf1..f777056e9643 100644
--- a/nixos/modules/services/misc/shelfmark.nix
+++ b/nixos/modules/services/misc/shelfmark.nix
@@ -95,12 +95,6 @@ in
         ProtectKernelModules = true;
         ProtectKernelLogs = true;
         ProtectClock = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged"
-          "~@resources"
-        ];
 
         RestrictAddressFamilies = [
           "AF_INET"
@@ -112,7 +106,6 @@ in
 
         LockPersonality = true;
         ProtectHostname = true;
-        RestrictRealtime = true;
         RestrictNamespaces = true;
         ProtectProc = "invisible";
         ProcSubset = "pid";
