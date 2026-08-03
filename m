From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] udevCheckHook: enable `__structuredAttrs`
Date: Mon, 03 Aug 2026 07:57:12 +0000
Message-ID: <548713.patch.0f41c55306bd@nixpkgs.nixlore.dev>
In-Reply-To: <548713@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713/commits/0f41c55306bd4c8dc6b843bfc1c74c16fb2cd210
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udevCheckHook/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ud/udevCheckHook/package.nix b/pkgs/by-name/ud/udevCheckHook/package.nix
index b93b447a999b..42841b4d83af 100644
--- a/pkgs/by-name/ud/udevCheckHook/package.nix
+++ b/pkgs/by-name/ud/udevCheckHook/package.nix
@@ -18,6 +18,7 @@ makeSetupHook {
   substitutions = {
     udevadm = if applyHook then lib.getExe' systemdMinimal "udevadm" else "";
   };
+  __structuredAttrs = true;
   meta = {
     description = "Check validity of udev rules in outputs";
     maintainers = with lib.maintainers; [ grimmauld ];
