From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] {lomiri,lomiri-qt6}.lomiri-thumbnailer: Fix build on newer CMake version
Date: Fri, 11 Sep 2026 21:08:58 +0000
Message-ID: <562393.patch.dfed78711219@nixpkgs.nixlore.dev>
In-Reply-To: <562393@nixpkgs.nixlore.dev>
References: <562393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562393/commits/dfed78711219c43d1091cd3ba484ea50f2310b46
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default-enabled `skip-dbus-tests` option checks `lsb_release` and `uname` outputs to determine if some tests should be skipped
due to known-problems with Qt 5.6 on certain archs of Ubuntu Xenial through Zesty. if() code breaks if `lsb_release` is missing,
which is the case in our `stdenv`... but we're not Ubuntu, and we don't have Qt 5.6, so this whole branch is irrelevant for us
anyway.

Just disable the option, so we never have to enter the branch.
---
 pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
index 730c2d6b3a77..6038596ece4e 100644
--- a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
@@ -140,6 +140,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "GSETTINGS_COMPILE" true)
     # error: use of old-style cast to 'std::remove_reference<_GstElement*>::type' {aka 'struct _GstElement*'}
     (lib.cmakeBool "Werror" false)
+    # This is to work around an issue on old Ubuntu versions, which don't need it.
+    # Entering that branch errors out unless we add lsb_release. Just don't enter it.
+    (lib.cmakeBool "skip-dbus-tests" false)
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
