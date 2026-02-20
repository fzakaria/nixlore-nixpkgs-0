From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] sddm-sugar-dark: avoid .dev outputs propagation
Date: Fri, 20 Feb 2026 02:20:43 +0000
Message-ID: <492336.patch.959507dace3f@nixpkgs.nixlore.dev>
In-Reply-To: <492336@nixpkgs.nixlore.dev>
References: <492336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492336/commits/959507dace3fc30c801911ea49bd218369bd5860
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-sugar-dark/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sddm-sugar-dark/package.nix b/pkgs/by-name/sd/sddm-sugar-dark/package.nix
index 162f8e4ec266..ed9b093cd059 100644
--- a/pkgs/by-name/sd/sddm-sugar-dark/package.nix
+++ b/pkgs/by-name/sd/sddm-sugar-dark/package.nix
@@ -20,7 +20,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  buildInputs = with libsForQt5.qt5; [ qtgraphicaleffects ];
+  propagatedBuildInputs = [
+    # avoid .dev outputs propagation
+    libsForQt5.qtgraphicaleffects.out
+  ];
 
   installPhase =
     let
