From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kio-extras-kf5: fix install path
Date: Tue, 12 May 2026 19:56:27 +0000
Message-ID: <519529.patch.47813de5e8cb@nixpkgs.nixlore.dev>
In-Reply-To: <519529@nixpkgs.nixlore.dev>
References: <519529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519529/commits/47813de5e8cbe1c449b65e64a6e228b1f4eeddb7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kio-extras-kf5/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/misc/kio-extras-kf5/default.nix b/pkgs/kde/misc/kio-extras-kf5/default.nix
index 9a08af3eb75c..9686c3fa5c44 100644
--- a/pkgs/kde/misc/kio-extras-kf5/default.nix
+++ b/pkgs/kde/misc/kio-extras-kf5/default.nix
@@ -34,6 +34,12 @@ stdenv.mkDerivation rec {
     libsForQt5.wrapQtAppsHook
   ];
 
+  # override ECM defaults that assume Qt6
+  # this can't be cmakeFlags because we need this to be set last so it wins
+  preConfigure = ''
+    appendToVar cmakeFlags "-DKDE_INSTALL_LOGGINGCATEGORIESDIR=${placeholder "out"}/share/qlogging-categories5"
+  '';
+
   buildInputs =
     with libsForQt5;
     with libsForQt5.__internalKF5;
