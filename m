From: "fence" <fence@desu-mail.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ft2-clone: install .desktop & icon
Date: Tue, 03 Feb 2026 13:46:47 +0000
Message-ID: <486565.patch.d2ac5e8f3753@nixpkgs.nixlore.dev>
In-Reply-To: <486565@nixpkgs.nixlore.dev>
References: <486565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486565/commits/d2ac5e8f37538e7892bc8b54bb0c62e5cb3b008f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bcece9fe57bad89ecb2f5582106951df9ccea5b2)
---
 pkgs/by-name/ft/ft2-clone/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ft/ft2-clone/package.nix b/pkgs/by-name/ft/ft2-clone/package.nix
index 7e04918423e2..cb6072030124 100644
--- a/pkgs/by-name/ft/ft2-clone/package.nix
+++ b/pkgs/by-name/ft/ft2-clone/package.nix
@@ -29,6 +29,17 @@ stdenv.mkDerivation rec {
     libiconv
   ];
 
+  postInstall = ''
+    install -Dm444 "$src/release/other/Freedesktop.org Resources/Fasttracker II clone.desktop" \
+      $out/share/applications/ft2-clone.desktop
+    install -Dm444 "$src/release/other/Freedesktop.org Resources/Fasttracker II clone.png" \
+      $out/share/icons/hicolor/512x512/apps/ft2-clone.png
+    # gtk-update-icon-cache does not like whitespace. Note that removing this
+    # will not make the build fail, but it will make the NixOS test fail.
+    substituteInPlace $out/share/applications/ft2-clone.desktop \
+      --replace-fail "Icon=Fasttracker II clone" Icon=ft2-clone
+  '';
+
   passthru.tests = {
     ft2-clone-starts = nixosTests.ft2-clone;
   };
