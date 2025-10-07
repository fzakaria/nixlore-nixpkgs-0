From: "Anomalocaridid" <29845794+Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windowtolayer: 0-unstable-2025-01-26 -> 0.3.1
Date: Tue, 07 Oct 2025 20:45:09 +0000
Message-ID: <449649.patch.ac6ba99378a0@nixpkgs.nixlore.dev>
In-Reply-To: <449649@nixpkgs.nixlore.dev>
References: <449649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449649/commits/ac6ba99378a0943d5d0b21ad16859b6373092677
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windowtolayer/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wi/windowtolayer/package.nix b/pkgs/by-name/wi/windowtolayer/package.nix
index 7de4aaf37d20..fc83ce2f9d39 100644
--- a/pkgs/by-name/wi/windowtolayer/package.nix
+++ b/pkgs/by-name/wi/windowtolayer/package.nix
@@ -3,37 +3,36 @@
   rustPlatform,
   fetchFromGitLab,
   python3,
-  unstableGitUpdater,
   rustfmt,
+  nix-update-script,
 }:
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage rec {
   pname = "windowtolayer";
-  version = "0-unstable-2025-01-26";
+  version = "0.3.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mstoeckl";
     repo = "windowtolayer";
-    rev = "5ddb3a2834c834af4ec412bb2ba2c77431953d51";
-    hash = "sha256-PzKx8lkWDJGVj1Azc/vfbSPYV7x5+ZnCGMAAK4o207Y=";
+    tag = "v${version}";
+    hash = "sha256-TUet9DqLMsY34Mb9t4IKr3Z/JxrPgvufzanHI4D9dZg=";
   };
 
-  cargoHash = "sha256-XuSlbBLWUkPsA0DYC4qemvAGyynkkuznA5FGBKRmNso=";
+  cargoHash = "sha256-MqcutNzorDeYoGKWFbCzIrNuo1w2vwnGEFOuooZwPgk=";
 
   nativeBuildInputs = [
     python3
     rustfmt
   ];
 
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://gitlab.freedesktop.org/mstoeckl/windowtolayer.git";
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Display existing Wayland applications as a wallpaper instead";
     homepage = "https://gitlab.freedesktop.org/mstoeckl/windowtolayer";
     mainProgram = "windowtolayer";
     license = lib.licenses.gpl3Plus;
+    platforms = with lib.platforms; linux ++ freebsd;
     maintainers = with lib.maintainers; [ anomalocaris ];
   };
 }
