From: "c2fc2f" <contact@c2fc2f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ashell: fix build with forced system libraries
Date: Mon, 09 Nov 2026 07:41:34 +0000
Message-ID: <585301.patch.1fb6001460b6@nixpkgs.nixlore.dev>
In-Reply-To: <585301@nixpkgs.nixlore.dev>
References: <585301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585301/commits/1fb6001460b672e64e2b393a7e07911150967d17
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ashell/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
index 6fe9543f3907..54c085af8eb7 100644
--- a/pkgs/by-name/as/ashell/package.nix
+++ b/pkgs/by-name/as/ashell/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   autoPatchelfHook,
   pkg-config,
+  aws-lc,
   libxkbcommon,
   libGL,
   pipewire,
@@ -43,6 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
     pipewire
     udev
+    aws-lc
   ]
   ++ finalAttrs.runtimeDependencies;
 
