From: "qam1s" <qam1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] niri-punto: add qam1s as maintainer, enable structuredAttrs
Date: Tue, 13 Oct 2026 14:35:52 +0000
Message-ID: <573614.patch.9f946d055325@nixpkgs.nixlore.dev>
In-Reply-To: <573614@nixpkgs.nixlore.dev>
References: <573614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573614/commits/9f946d05532523e4e09e47f0a9214c4f8203414f
X-GitHub-Login: qam1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 5 +++++
 pkgs/by-name/ni/niri-punto/package.nix | 4 +++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index df0e875e389b..8d34cd084cb7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24026,6 +24026,11 @@
     githubId = 12017109;
     name = "Rabindra Dhakal";
   };
+  qam1s = {
+    name = "Ilya";
+    github = "qam1s";
+    githubId = 161213394;
+  };
   qb114514 = {
     name = "qb114514";
     email = "GNUqb114514@outlook.com";
diff --git a/pkgs/by-name/ni/niri-punto/package.nix b/pkgs/by-name/ni/niri-punto/package.nix
index 03a81fa3d588..922cf02c8935 100644
--- a/pkgs/by-name/ni/niri-punto/package.nix
+++ b/pkgs/by-name/ni/niri-punto/package.nix
@@ -17,6 +17,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-Wqnv0fgMcixsKVuZlnHnwAN0lFD8FCaqgFndNW8RERQ=";
 
+  __structuredAttrs = true;
+
   postInstall = ''
     install -Dm644 contrib/70-niri-punto.rules $out/lib/udev/rules.d/70-niri-punto.rules
     install -Dm644 contrib/niri-punto.service $out/lib/systemd/user/niri-punto.service
@@ -28,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Keyboard layout corrector for the niri Wayland compositor";
     homepage = "https://github.com/qam1s/niri-punto";
     license = licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = [ maintainers.qam1s ];
     mainProgram = "niri-punto";
     platforms = platforms.linux;
   };
