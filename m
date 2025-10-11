From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/90] nixos/tuned: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:12 +0000
Message-ID: <450933.patch.fd817db90a8b@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/fd817db90a8b397339866c161679ed77b608d00f
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/tuned.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
index 1ce62f6ff011..8348eb950834 100644
--- a/nixos/modules/services/hardware/tuned.nix
+++ b/nixos/modules/services/hardware/tuned.nix
@@ -53,7 +53,7 @@ let
       };
 
       profile_dirs = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/etc/tuned/profiles";
         # Ensure we always have the vendored profiles available
         apply = dirs: "${cfg.package}/lib/tuned/profiles," + dirs;
