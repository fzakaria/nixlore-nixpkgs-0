From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qscreenshot: mark as broken on darwin
Date: Mon, 03 Nov 2025 23:00:58 +0000
Message-ID: <458272.patch.a4d9d9eb1560@nixpkgs.nixlore.dev>
In-Reply-To: <458272@nixpkgs.nixlore.dev>
References: <458272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458272/commits/a4d9d9eb1560509bb06b3afc3173f39c64c577ce
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qscreenshot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qs/qscreenshot/package.nix b/pkgs/by-name/qs/qscreenshot/package.nix
index c6356a75b665..41d0c52cd6c5 100644
--- a/pkgs/by-name/qs/qscreenshot/package.nix
+++ b/pkgs/by-name/qs/qscreenshot/package.nix
@@ -40,5 +40,7 @@ stdenv.mkDerivation {
     license = licenses.gpl2;
     platforms = platforms.all;
     maintainers = [ maintainers.bjornfor ];
+    # last successful hydra build on darwin was in 2019
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
