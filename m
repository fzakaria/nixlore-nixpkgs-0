From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacs.pkgs.ghostel: teach updateScript to update vendored zig deps
Date: Wed, 22 Jul 2026 13:09:44 +0000
Message-ID: <544551.patch.7e71cc6192d0@nixpkgs.nixlore.dev>
In-Reply-To: <544551@nixpkgs.nixlore.dev>
References: <544551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544551/commits/7e71cc6192d0db14f94f1d5d25fa84033cd9ae7f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/ghostel/package.nix   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index 588218f3f05a..65ce4fe60a00 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -69,9 +69,10 @@ melpaBuild {
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--custom-dep=deps" ]; };
 
     inherit module;
+    inherit (module) deps;
   };
 
   meta = {
