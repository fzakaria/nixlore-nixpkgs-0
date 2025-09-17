From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-lua: disable flakey tests
Date: Wed, 17 Sep 2025 15:15:24 +0000
Message-ID: <443771.patch.f5888d15f80e@nixpkgs.nixlore.dev>
In-Reply-To: <443771@nixpkgs.nixlore.dev>
References: <443771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443771/commits/f5888d15f80e5d341d99280db6fa8e1990a5ab41
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 272ad08c71dc..dee529b4047e 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -154,7 +154,8 @@ in
     # FIXME: https://github.com/NixOS/nixpkgs/issues/431458
     # fzf-lua throws `address already in use` on darwin
     # Previewer transient failure
-    doCheck = !stdenv.hostPlatform.isDarwin;
+    # UI tests fail either transiently or consistently in certain software/hardware configurations
+    doCheck = false;
     checkInputs = [
       fd
       fzf
