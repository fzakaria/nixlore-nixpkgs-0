From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] openttd: fix cross-compilation
Date: Sat, 31 Oct 2026 03:58:17 +0000
Message-ID: <581254.patch.149da6e46bfb@nixpkgs.nixlore.dev>
In-Reply-To: <581254@nixpkgs.nixlore.dev>
References: <581254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581254/commits/149da6e46bfb85b86b150b3bb1410e308f6ef066
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index 0ed14dc590c1..ad24b5cde40b 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -54,6 +54,7 @@ let
       install -Dm555 src/strgen/strgen -t $out/bin
       install -Dm555 src/settingsgen/settingsgen -t $out/bin
     '';
+    doInstallCheck = false;
   });
 in
 stdenv.mkDerivation (finalAttrs: {
