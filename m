From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains.rider: add missing libxcb-keysyms dependency
Date: Sat, 16 Aug 2025 10:42:47 +0000
Message-ID: <434197.patch.0d8b41862150@nixpkgs.nixlore.dev>
In-Reply-To: <434197@nixpkgs.nixlore.dev>
References: <434197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434197/commits/0d8b418621505340ecb479ea86e83e10455296cc
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index b3e504f12cdb..c88482fa86b1 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -324,6 +324,9 @@ rec {
         lttng-ust_2_12
         musl
       ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        xorg.xcbutilkeysyms
+      ]
       ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch) [
         expat
         libxml2
