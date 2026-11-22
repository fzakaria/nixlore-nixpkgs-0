From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaction-plugins.reaction-plugin-httpban: fix build with sys libs
Date: Sun, 22 Nov 2026 06:11:29 +0000
Message-ID: <591607.patch.f3e68e843ad1@nixpkgs.nixlore.dev>
In-Reply-To: <591607@nixpkgs.nixlore.dev>
References: <591607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591607/commits/f3e68e843ad13f3fef275a45cf250184a80bf9eb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../re/reaction/plugins/reaction-plugin-httpban.nix    | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reaction/plugins/reaction-plugin-httpban.nix b/pkgs/by-name/re/reaction/plugins/reaction-plugin-httpban.nix
index eecd54876b96..a3ab0f355616 100644
--- a/pkgs/by-name/re/reaction/plugins/reaction-plugin-httpban.nix
+++ b/pkgs/by-name/re/reaction/plugins/reaction-plugin-httpban.nix
@@ -1,8 +1,16 @@
 {
   reaction,
   cmake,
+  pkg-config,
+  zstd,
   ...
 }:
 reaction.mkReactionPlugin "reaction-plugin-httpban" {
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    zstd
+  ];
 }
