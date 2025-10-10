From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] live-chart: drop
Date: Fri, 10 Oct 2025 14:27:09 +0000
Message-ID: <450691.patch.49c24b6cc0ca@nixpkgs.nixlore.dev>
In-Reply-To: <450691@nixpkgs.nixlore.dev>
References: <450691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450691/commits/49c24b6cc0ca5793ad4cefb2dc348784b7ba26eb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/live-chart/package.nix | 50 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/li/live-chart/package.nix

diff --git a/pkgs/by-name/li/live-chart/package.nix b/pkgs/by-name/li/live-chart/package.nix
deleted file mode 100644
index 942fe3545562..000000000000
--- a/pkgs/by-name/li/live-chart/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  gtk4,
-  libgee,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "live-chart";
-  version = "1.10.0";
-
-  src = fetchFromGitHub {
-    owner = "lcallarec";
-    repo = "live-chart";
-    rev = finalAttrs.version;
-    hash = "sha256-SOZJ9sVrmsZybs5BVXWmqBJ/P7SZI/X8TGWHXGvXAU8=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    vala
-  ];
-
-  buildInputs = [
-    gtk4
-    libgee
-  ];
-
-  strictDeps = true;
-
-  meta = {
-    description = "Real-time charting library for Vala and GTK4 based on Cairo";
-    homepage = "https://github.com/lcallarec/live-chart";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ aleksana ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 88a97c9b8ee4..9a8efe094338 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1413,6 +1413,7 @@ mapAliases {
   litecoind = throw "litecoind has been removed as nobody was maintaining it and the packaged version had known vulnerabilities"; # Added 2024-11-24
   Literate = literate; # Added 2024-06-12
   littlenavmap = throw "littlenavmap has been removed as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
+  live-chart = throw "live-chart has been removed as it is no longer used in Nixpkgs. livechart-2 (elementary's fork) is available as pantheon.live-chart"; # Added 2025-10-10
   llama = walk; # Added 2023-01-23
 
   # Linux kernels
