From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] prefer-remote-fetch: recalculate expectDrvArgs if the original fetcher provides one
Date: Sat, 15 Nov 2025 20:12:29 +0000
Message-ID: <462034.patch.41626a2c301c@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034/commits/41626a2c301c11fc14414a4aee1beb61fbb4f0db
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/prefer-remote-fetch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/prefer-remote-fetch/default.nix b/pkgs/build-support/prefer-remote-fetch/default.nix
index 47f724f57f0b..0c421e15307b 100644
--- a/pkgs/build-support/prefer-remote-fetch/default.nix
+++ b/pkgs/build-support/prefer-remote-fetch/default.nix
@@ -16,6 +16,7 @@ let
     orig:
     (if self.lib.isAttrs orig then orig else { })
     // self.lib.extendMkDerivation {
+      calculateExpectDrvArgs = orig ? expectDrvArgs;
       constructDrv = orig;
       extendDrvArgs =
         finalAttrs:
