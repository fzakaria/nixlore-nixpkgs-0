From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clementine: allow easy overriding
Date: Mon, 20 Jul 2026 06:17:29 +0000
Message-ID: <543717.patch.fc2aa85dc6be@nixpkgs.nixlore.dev>
In-Reply-To: <543717@nixpkgs.nixlore.dev>
References: <543717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543717/commits/fc2aa85dc6be7d914dd32c68a061d8420154de52
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clementine/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
index c4b29ef4bb63..f4fdb5535478 100644
--- a/pkgs/by-name/cl/clementine/package.nix
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -32,14 +32,13 @@
   libsepol,
   orc,
   alsa-lib,
+  withIpod ? config.clementine.ipod or false,
+  withMTP ? config.clementine.mtp or true,
+  withCD ? config.clementine.cd or true,
+  withCloud ? config.clementine.cloud or true,
 }:
 
 let
-  withIpod = config.clementine.ipod or false;
-  withMTP = config.clementine.mtp or true;
-  withCD = config.clementine.cd or true;
-  withCloud = config.clementine.cloud or true;
-
   gst_plugins = with gst_all_1; [
     gst-plugins-base
     gst-plugins-good
