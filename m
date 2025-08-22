From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] krunner-pass: drop
Date: Fri, 22 Aug 2025 08:03:21 +0000
Message-ID: <435812.patch.8dc328a87b2f@nixpkgs.nixlore.dev>
In-Reply-To: <435812@nixpkgs.nixlore.dev>
References: <435812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435812/commits/8dc328a87b2f6675752ccd07fc5cd1725fece387
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/krunner-pass/default.nix  | 63 -------------------
 .../security/krunner-pass/pass-path.patch     | 13 ----
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  3 -
 4 files changed, 1 insertion(+), 79 deletions(-)
 delete mode 100644 pkgs/tools/security/krunner-pass/default.nix
 delete mode 100644 pkgs/tools/security/krunner-pass/pass-path.patch

diff --git a/pkgs/tools/security/krunner-pass/default.nix b/pkgs/tools/security/krunner-pass/default.nix
deleted file mode 100644
index 00f76354d09d..000000000000
--- a/pkgs/tools/security/krunner-pass/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  extra-cmake-modules,
-  kauth,
-  krunner,
-  pass,
-}:
-
-mkDerivation rec {
-  pname = "krunner-pass";
-  # when upgrading the version, check if cmakeFlags is still needed
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "akermu";
-    repo = "krunner-pass";
-    rev = "v${version}";
-    sha256 = "032fs2174ls545kjixbhzyd65wgxkw4s5vg8b20irc5c9ak3pxm0";
-  };
-
-  buildInputs = [
-    kauth
-    krunner
-    (pass.withExtensions (p: with p; [ pass-otp ]))
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/peterhoeg/krunner-pass/commit/be2695f4ae74b0cccec8294defcc92758583d96b.patch";
-      sha256 = "098dqnal57994p51p2srfzg4lgcd6ybp29h037llr9cdv02hdxvl";
-      name = "fix_build.patch";
-    })
-    ./pass-path.patch
-  ];
-
-  CXXFLAGS = [
-    ''-DNIXPKGS_PASS=\"${lib.getBin pass}/bin/pass\"''
-  ];
-
-  cmakeFlags = [
-    # there are *lots* of pointless warnings in v1.3.0
-    "-Wno-dev"
-    # required for kf5auth to work correctly
-    "-DCMAKE_POLICY_DEFAULT_CMP0012=NEW"
-  ];
-
-  meta = with lib; {
-    description = "Integrates krunner with pass the unix standard password manager (https://www.passwordstore.org/)";
-    homepage = "https://github.com/akermu/krunner-pass";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ ysndr ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/krunner-pass/pass-path.patch b/pkgs/tools/security/krunner-pass/pass-path.patch
deleted file mode 100644
index 4ceb3c5d92da..000000000000
--- a/pkgs/tools/security/krunner-pass/pass-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/pass.cpp b/pass.cpp
-index c02f9d0..85c5b99 100644
---- a/pass.cpp
-+++ b/pass.cpp
-@@ -193,7 +193,7 @@ void Pass::run(const Plasma::RunnerContext &context, const Plasma::QueryMatch &m
-     } else {
-         args << "show" << match.text();
-     }
--    pass->start("pass", args);
-+    pass->start(NIXPKGS_PASS, args);
-
-     connect(pass, static_cast<void(QProcess::*)(int, QProcess::ExitStatus)>(&QProcess::finished),
-             [=](int exitCode, QProcess::ExitStatus exitStatus) {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6d9ed5ed7e3e..2f90195e3481 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1251,6 +1251,7 @@ mapAliases {
   krename = throw "'krename' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
   krita-beta = throw "'krita-beta' has been renamed to/replaced by 'krita'"; # Converted to throw 2024-10-17
   krun = throw "'krun' has been renamed to/replaced by 'muvm'"; # Added 2025-05-01
+  krunner-pass = throw "'krunner-pass' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   krunner-translator = throw "'krunner-translator' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   kubei = kubeclarity; # Added 2023-05-20
   kubo-migrator-all-fs-repo-migrations = kubo-fs-repo-migrations; # Added 2024-09-24
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e3f1779c081..e9fe3b9a024c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3322,9 +3322,6 @@ with pkgs;
 
   kio-fuse = libsForQt5.callPackage ../tools/filesystems/kio-fuse { };
 
-
-  krunner-pass = libsForQt5.callPackage ../tools/security/krunner-pass { };
-
   krunvm = callPackage ../applications/virtualization/krunvm {
     inherit (darwin) sigtool;
   };
