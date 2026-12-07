From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: take meta.mainProgram from the compiler, not the wrapper name
Date: Mon, 07 Dec 2026 07:29:03 +0000
Message-ID: <598641.patch.7d7cda2e3cc1@nixpkgs.nixlore.dev>
In-Reply-To: <598641@nixpkgs.nixlore.dev>
References: <598641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598641/commits/7d7cda2e3cc1f3d36883e1eff166a6e3073e5b77
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 91c0cd496b52..b7ad1b0ec73e 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -1057,6 +1057,6 @@ stdenvNoCC.mkDerivation {
     // {
       description = attrByPath [ "meta" "description" ] "System C compiler" cc_ + " (wrapper script)";
       priority = 10;
-      mainProgram = if name != "" then name else "${targetPrefix}${ccName}";
+      mainProgram = "${targetPrefix}${ccName}";
     };
 }
