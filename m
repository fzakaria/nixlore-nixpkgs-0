From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] prefer-remote-fetch: recalculate expectDrvArgs if the original fetcher provides one
Date: Sun, 16 Aug 2026 08:06:54 +0000
Message-ID: <553251.patch.5d1f8e71aae3@nixpkgs.nixlore.dev>
In-Reply-To: <553251@nixpkgs.nixlore.dev>
References: <553251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553251/commits/5d1f8e71aae3591dcd2f5f2c642e404a477dcc90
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
