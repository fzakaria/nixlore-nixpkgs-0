From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rumno: center OSD when using layer-shell
Date: Fri, 13 Feb 2026 21:28:37 +0000
Message-ID: <490227.patch.4cb7f1db55c3@nixpkgs.nixlore.dev>
In-Reply-To: <490227@nixpkgs.nixlore.dev>
References: <490227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490227/commits/4cb7f1db55c3b1b1c9e03d2e558c7f11b8feddf2
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumno/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ru/rumno/package.nix b/pkgs/by-name/ru/rumno/package.nix
index 0278c902605d..75fd59cb1291 100644
--- a/pkgs/by-name/ru/rumno/package.nix
+++ b/pkgs/by-name/ru/rumno/package.nix
@@ -33,6 +33,12 @@ rustPlatform.buildRustPackage {
   postPatch = ''
     substituteInPlace src/common/daemon.rs \
       --replace-fail "        .umask(0o777)" "        .umask(0o077)"
+
+    # Under Wayland (wlroots compositors), rumno uses layer-shell. The upstream default anchored
+    # the surface to the top edge; for volume/brightness OSD we want it centered.
+    substituteInPlace src/ui/app.rs \
+      --replace-fail "            window.set_anchor(Edge::Top, true);" "            window.set_anchor(Edge::Top, false);" \
+      --replace-fail "            window.set_layer_shell_margin(Edge::Top, 60);" "            window.set_layer_shell_margin(Edge::Top, 0);"
   '';
 
   nativeBuildInputs = [
