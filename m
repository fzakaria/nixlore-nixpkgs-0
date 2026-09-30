From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sportstracker: Fix incorrect openjfx override
Date: Wed, 30 Sep 2026 17:19:08 +0000
Message-ID: <568738.patch.69d35310c1b6@nixpkgs.nixlore.dev>
In-Reply-To: <568738@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738/commits/69d35310c1b6c1d153662e2f2422face9d36a13a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No functional changes, this just makes it change the correct attribute
---
 pkgs/by-name/sp/sportstracker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/sportstracker/package.nix b/pkgs/by-name/sp/sportstracker/package.nix
index 4c8a60fc4fce..44553562b780 100644
--- a/pkgs/by-name/sp/sportstracker/package.nix
+++ b/pkgs/by-name/sp/sportstracker/package.nix
@@ -15,7 +15,7 @@ let
     if jdk21.pname == "openjdk" then
       jdk21.override {
         enableJavaFX = true;
-        openjfx21 = openjfx21.override { withWebKit = true; };
+        openjfx_jdk = openjfx21.override { withWebKit = true; };
       }
     else
       throw "bad jdk variant";
