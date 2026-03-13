From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papirus-icon-theme: disable slow fixupPhase
Date: Fri, 13 Mar 2026 19:31:12 +0000
Message-ID: <499650.patch.953a846f2a38@nixpkgs.nixlore.dev>
In-Reply-To: <499650@nixpkgs.nixlore.dev>
References: <499650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499650/commits/953a846f2a38abc124997eda5f0ad382153d1efc
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papirus-icon-theme/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/papirus-icon-theme/package.nix b/pkgs/by-name/pa/papirus-icon-theme/package.nix
index dee8528770f7..cc951bf2834d 100644
--- a/pkgs/by-name/pa/papirus-icon-theme/package.nix
+++ b/pkgs/by-name/pa/papirus-icon-theme/package.nix
@@ -35,6 +35,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   dontDropIconThemeCache = true;
+  # the fixupPhase is extremely slow
+  dontFixup = true;
 
   installPhase = ''
     runHook preInstall
