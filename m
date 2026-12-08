From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mir: remove unused nettle dependency
Date: Tue, 08 Dec 2026 13:13:50 +0000
Message-ID: <599239.patch.afa8d97dd573@nixpkgs.nixlore.dev>
In-Reply-To: <599239@nixpkgs.nixlore.dev>
References: <599239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599239/commits/afa8d97dd5739cd0bd622fd34781afe7314e3700
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 8148736a3b81..23b41b08e04d 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -165,7 +165,6 @@ stdenv.mkDerivation (
       yaml-cpp
       lttng-ust
       libgbm
-      nettle
       udev
       wayland
       libx11
@@ -173,6 +172,9 @@ stdenv.mkDerivation (
       xorgproto
       xwayland
     ]
+    ++ lib.optionals (lib.strings.versionOlder version "2.17.0") [
+      nettle
+    ]
     ++ lib.optionals (lib.strings.versionAtLeast version "2.18.0") [
       libapparmor
     ]
