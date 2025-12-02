From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beets: Allow to override any argument (not just ffmpeg)
Date: Tue, 02 Dec 2025 08:47:26 +0000
Message-ID: <467057.patch.6abd23f7c321@nixpkgs.nixlore.dev>
In-Reply-To: <467057@nixpkgs.nixlore.dev>
References: <467057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467057/commits/6abd23f7c3211bb73dc8b632d42b79d899bffe5a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beets/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/be/beets/package.nix b/pkgs/by-name/be/beets/package.nix
index e6b2b42c61b4..b9776632b208 100644
--- a/pkgs/by-name/be/beets/package.nix
+++ b/pkgs/by-name/be/beets/package.nix
@@ -1,10 +1,8 @@
 {
-  ffmpeg,
   python3Packages,
-}:
+  ...
+}@args:
 
 python3Packages.toPythonApplication (
-  python3Packages.beets.override {
-    inherit ffmpeg;
-  }
+  python3Packages.beets.override (builtins.removeAttrs args [ "python3Packages" ])
 )
