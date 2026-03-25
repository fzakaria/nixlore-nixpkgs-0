From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] barrage: fix build
Date: Wed, 25 Mar 2026 01:31:20 +0000
Message-ID: <503210.patch.6bea196e926f@nixpkgs.nixlore.dev>
In-Reply-To: <503210@nixpkgs.nixlore.dev>
References: <503210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503210/commits/6bea196e926f18a76ce73f63a47fbc97015726f0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barrage/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ba/barrage/package.nix b/pkgs/by-name/ba/barrage/package.nix
index c07a8ddba810..93ad9db5a828 100644
--- a/pkgs/by-name/ba/barrage/package.nix
+++ b/pkgs/by-name/ba/barrage/package.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cGYrG7A4Ffh51KyR+UpeWu7A40eqxI8g4LefBIs18kg=";
   };
 
+  postPatch = ''
+    substituteInPlace src/main.c \
+      --replace-fail "void refresh_screen()" "void refresh_screen(SDL_Surface *screen)"
+  '';
+
   buildInputs = [
     SDL
     SDL_mixer
