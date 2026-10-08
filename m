From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages: Gear 26.08.1 -> 26.08.2
Date: Thu, 08 Oct 2026 14:16:10 +0000
Message-ID: <571742.patch.824f8777bb02@nixpkgs.nixlore.dev>
In-Reply-To: <571742@nixpkgs.nixlore.dev>
References: <571742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571742/commits/824f8777bb024f86f8ddb14c4cded27f93965736
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kdeconnect-kde/default.nix |   11 +
 pkgs/kde/gear/kdenlive/default.nix       |    3 +-
 pkgs/kde/gear/kdenlive/no-qmllint.patch  |   13 -
 pkgs/kde/generated/sources/gear.json     | 1512 +++++++++++-----------
 4 files changed, 769 insertions(+), 770 deletions(-)
 delete mode 100644 pkgs/kde/gear/kdenlive/no-qmllint.patch

diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
index 8a34ac56f301..51a146c40d9b 100644
--- a/pkgs/kde/gear/kdeconnect-kde/default.nix
+++ b/pkgs/kde/gear/kdeconnect-kde/default.nix
@@ -12,6 +12,7 @@
   libei,
   libevdev,
   libfakekey,
+  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "kdeconnect-kde";
@@ -20,6 +21,16 @@ mkKdeDerivation {
     (replaceVars ./hardcode-sshfs-path.patch {
       sshfs = lib.getExe sshfs;
     })
+
+    # backport fixes for udev rule install path
+    (fetchpatch {
+      url = "https://invent.kde.org/network/kdeconnect-kde/-/commit/a0d71485a540270421261e05cbe9102a0031ec34.diff";
+      hash = "sha256-Klfz3a4AfUMNGWqk/E8xqRvqg7Wn0PrB9+aYmUHoNGM=";
+    })
+    (fetchpatch {
+      url = "https://invent.kde.org/network/kdeconnect-kde/-/commit/e00d56efce0409a4a7905f7f105d06d5c96031d0.diff";
+      hash = "sha256-nRaQSR/jKHgaiSmrJaYNqSI0Hd2QmtwHWUZY8TeL/2Y=";
+    })
   ];
 
   # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index b513ac97bd14..c7f691ea7147 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -26,11 +26,12 @@ mkKdeDerivation {
       inherit mlt glaxnimate;
       ffmpeg = ffmpeg-full;
     })
-    ./no-qmllint.patch
   ];
 
   extraCmakeFlags = [
     "-DFETCH_OTIO=0"
+    # breaks because our QML import paths are not set up at build time
+    "-DBUILD_RUN_QMLLINT=0"
   ];
 
   extraNativeBuildInputs = [
diff --git a/pkgs/kde/gear/kdenlive/no-qmllint.patch b/pkgs/kde/gear/kdenlive/no-qmllint.patch
deleted file mode 100644
index bee6b2449bfb..000000000000
--- a/pkgs/kde/gear/kdenlive/no-qmllint.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 0b01d9a44e..8efe4e3eb6 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -365,8 +365,6 @@ if (BUILD_QCH)
-     )
- endif()
- 
--add_dependencies(kdenlive all_qmllint)
--
- ecm_finalize_qml_module(kdenliveLib
-     DESTINATION ${KDE_INSTALL_QMLDIR})
- 
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index c8ce286814d1..d84b8ab1713f 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1262 +1,1262 @@
 {
   "accessibility-inspector": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/accessibility-inspector-26.08.1.tar.xz",
-    "hash": "sha256-jz9ZTA2T/Gjfih+qAhVd/bM4GlSFQ1I4vIZHgfxLraQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/accessibility-inspector-26.08.2.tar.xz",
+    "hash": "sha256-CoY9hwuD1u5Lzecigs0iZDnWMjCeB/GDsGdDYyNtZyY="
   },
   "akonadi": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/akonadi-26.08.1.tar.xz",
-    "hash": "sha256-QLfqxHEzPqpOoKAQWGZg0lOd71umH5Fp1BKcK1abTDQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-26.08.2.tar.xz",
+    "hash": "sha256-hXRoFxYRUqPIh8MsqrryFjOWeW8q2Pw6xjjiyR9LD70="
   },
   "akonadi-calendar": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/akonadi-calendar-26.08.1.tar.xz",
-    "hash": "sha256-f9kve0vis2/zO5bshmgoW5Z9Og3NJtYayYJlJNyZz7o="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-calendar-26.08.2.tar.xz",
+    "hash": "sha256-7+DAlJCKT+vpOf9clvsZHPJR04ITFBCLXrz91IjANGs="
   },
   "akonadi-calendar-tools": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/akonadi-calendar-tools-26.08.1.tar.xz",
-    "hash": "sha256-pN51t6COpTESLiLxG8WbbuIZesLpfde+TlGs+88a88A="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-calendar-tools-26.08.2.tar.xz",
+    "hash": "sha256-9QC1uf6dNKP9A/fpwqnNmTD51nzmazGCaCbeUI4lAdw="
   },
   "akonadi-contacts": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/akonadi-contacts-26.08.1.tar.xz",
-    "hash": "sha256-lolOgq3/Pg/4TbTm7XV6YpcdSDXHhe+zU2Y6dlUAUOQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-contacts-26.08.2.tar.xz",
+    "hash": "sha256-GOWuV5b7oLzJ4Zax5K/FLXBNoGfUVnrsmwAT4C8/yw8="
   },
   "akonadi-import-wizard": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/akonadi-import-wizard-26.08.1.tar.xz",
-    "hash": "sha256-r1wmt03OZJdEA7rJGCyEd/v9mTaZeGcLXiruWI+tRpk="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-import-wizard-26.08.2.tar.xz",
+    "hash": "sha256-m8Wd5P8Atkht7SGlK5bTNBKK17KDJm2oG+I9qeveU70="
   },
   "akonadi-mime": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/akonadi-mime-26.08.1.tar.xz",
-    "hash": "sha256-NEJAzFJ3y8CmjJE/akoTgoetvXZR+ft+82zxCnBTiZM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-mime-26.08.2.tar.xz",
+    "hash": "sha256-HyYMCZsB/17vy6PJ1wa37OF7JRpXGa+kPY9Aze8NqvU="
   },
   "akonadi-search": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/akonadi-search-26.08.1.tar.xz",
-    "hash": "sha256-a85VlfXx8NSeqnd9hsTHTIMIbpPxfxipPFHCRziil6I="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadi-search-26.08.2.tar.xz",
+    "hash": "sha256-dQjeNWBvMb2c+igEo2hvIy5Qchz3rSBmA738K4vEjco="
   },
   "akonadiconsole": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/akonadiconsole-26.08.1.tar.xz",
-    "hash": "sha256-X6DDvEh8xn9pqI0d1UVSUL7ODyBP9GNe3FsUWgz6yKI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/akonadiconsole-26.08.2.tar.xz",
+    "hash": "sha256-LR/pV1ixh4Rg6RtgvGUmdIbbMI5SGZqQ9g71RwMhCUk="
   },
   "akregator": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/akregator-26.08.1.tar.xz",
-    "hash": "sha256-79vsd+gDASByw7689T6BDhfkhGGhZhJIQPb+QpozbwE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/akregator-26.08.2.tar.xz",
+    "hash": "sha256-2BnfjkU+RRZ+2Qw7+ZBzAX8yX3koMrl86d9URfhE3u0="
   },
   "alligator": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/alligator-26.08.1.tar.xz",
-    "hash": "sha256-WzEmOYLwnPr4Q1V3INv1CI2kerfCTq853WK4qROHIF0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/alligator-26.08.2.tar.xz",
+    "hash": "sha256-9ACXvMbYqziMCpKHxAyIYhSk7GSNr3g+lV0Hnzq8e1M="
   },
   "analitza": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/analitza-26.08.1.tar.xz",
-    "hash": "sha256-RxnJw51vNIYsr8b15OOw+I+5lhZ7Rv6gQV4DlupUXbg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/analitza-26.08.2.tar.xz",
+    "hash": "sha256-+W1OzMIFfXD6VdpoKUKOKimO6+hZJi3qKiaMRMz6owk="
   },
   "angelfish": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/angelfish-26.08.1.tar.xz",
-    "hash": "sha256-JaYykwc//LbWkg+uEyusxbEUy76qEhyhZxNQyT1Il1I="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/angelfish-26.08.2.tar.xz",
+    "hash": "sha256-C6gSckFIIApzjgY5iUZ0EggihfCMkxeCiMxEemxkAno="
   },
   "arianna": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/arianna-26.08.1.tar.xz",
-    "hash": "sha256-r/ofJ9l2CLrYqwhxygaQbUcSfAcxvUdZ+XXn5ZzR/wA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/arianna-26.08.2.tar.xz",
+    "hash": "sha256-jkvbmaH7DLD/7UDTcH2JuzM6ZOeBu805zomhXPY9p4U="
   },
   "ark": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ark-26.08.1.tar.xz",
-    "hash": "sha256-Cyd6KCYwdDWc4aG5lMg+l0GHwJAeMg3LrGBC4QS02M4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ark-26.08.2.tar.xz",
+    "hash": "sha256-7x5sR/sX5XJxkX9x1yzQk+7nyIvN9nl1OVhJja5tQ6A="
   },
   "artikulate": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/artikulate-26.08.1.tar.xz",
-    "hash": "sha256-aF/SLtoyCKF7LzENHROmT7SgQlGJGzCy2Z56P2TBOSA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/artikulate-26.08.2.tar.xz",
+    "hash": "sha256-1Q1D8f+QEbhsraPYgxYTACNpFWLdckjzC1TGLAfreY8="
   },
   "audex": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/audex-26.08.1.tar.xz",
-    "hash": "sha256-z1WMdCG8zGEWKLouMzoco++4CSKuuZ1AcCbrvgw4QWI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/audex-26.08.2.tar.xz",
+    "hash": "sha256-YZECCfw4ESsAcigJvOujSw+BYhBqICjOKxZ/5m4OvUU="
   },
   "audiocd-kio": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/audiocd-kio-26.08.1.tar.xz",
-    "hash": "sha256-k2+XK2z28GwFmY8ZSvu899gUSUUwUkWufV8dPlmL5SE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/audiocd-kio-26.08.2.tar.xz",
+    "hash": "sha256-+TboE+qlUVojZbEPYjhhMin2oX+hCoZtfKINT5XAd4w="
   },
   "audiotube": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/audiotube-26.08.1.tar.xz",
-    "hash": "sha256-8mvyn/KM2n953B3GtGwVnt8yFJ2YqkGSarPUGQ2659M="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/audiotube-26.08.2.tar.xz",
+    "hash": "sha256-RtRq9RQn9toM68IX7CIZFh3W+dig2PJSSPMlfuFNT/c="
   },
   "baloo-widgets": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/baloo-widgets-26.08.1.tar.xz",
-    "hash": "sha256-tK9cxl2IarnSqAclThEpXlhdfO3Zk9Kzt48vF+On9UQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/baloo-widgets-26.08.2.tar.xz",
+    "hash": "sha256-RF79ao6ar80qht1H7MVFnDkFQwO6ZQyJiJPN6NsvW/Y="
   },
   "blinken": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/blinken-26.08.1.tar.xz",
-    "hash": "sha256-Xo1UkQYkDhmO11gibmxXm1RaK95X7CafWMO6ooTTMPQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/blinken-26.08.2.tar.xz",
+    "hash": "sha256-SZjk9iWu/uFJjFV4fhjZDgh78rmPjBWRaE7/sZSllvw="
   },
   "bomber": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/bomber-26.08.1.tar.xz",
-    "hash": "sha256-8s6qliP8LDGlEyTp5pvFI4byBcSQHVaiXTtH5uvoo4Q="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/bomber-26.08.2.tar.xz",
+    "hash": "sha256-2QJSX8rhU8Jho0uIRuCnsV/Fidimo8h4dmCTDaT/fP4="
   },
   "bovo": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/bovo-26.08.1.tar.xz",
-    "hash": "sha256-CSBLTAUecQMYgRmr5+2Eneo4TQGPv2+GW02s7IPDWmQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/bovo-26.08.2.tar.xz",
+    "hash": "sha256-Q3BP9uEZmy/sHGphHLTCc6obrPUWKruJG+gcq95Vo4U="
   },
   "calendarsupport": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/calendarsupport-26.08.1.tar.xz",
-    "hash": "sha256-ZJDSpw/POTqK8dqvVxuguIly+asbCR/7Lf8ZrFIEI7w="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/calendarsupport-26.08.2.tar.xz",
+    "hash": "sha256-LFm8fp/Xg0FF3gpfPdj32/SmJE1fKG4O32jMSG5kLxQ="
   },
   "calindori": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/calindori-26.08.1.tar.xz",
-    "hash": "sha256-n/HLDW1A5H8WVbzU0lLZlGWihot0hkuugAQBYQEJ/lM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/calindori-26.08.2.tar.xz",
+    "hash": "sha256-PLmbux7Qt4+zpqiZrXPHzE1HCo7W5MgHTIMCtV+wRY8="
   },
   "calligra": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/calligra-26.08.1.tar.xz",
-    "hash": "sha256-kIT5PszTuGXWOK6MuYm8szTt6m9VC6aHSiggSChPzMw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/calligra-26.08.2.tar.xz",
+    "hash": "sha256-9LnBH1lXeY+s5s8pg0aV12UGxeKASeIavLYohM6cyWw="
   },
   "cantor": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/cantor-26.08.1.tar.xz",
-    "hash": "sha256-WTWky9R9DchBItVuloyL3VQW+Lmmm4+X9C95G1Jtw7A="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/cantor-26.08.2.tar.xz",
+    "hash": "sha256-u1YzYXXpCHApDnQy81BJrFBWOk27uRAu/naWr4B7Q3c="
   },
   "colord-kde": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/colord-kde-26.08.1.tar.xz",
-    "hash": "sha256-/0HlHtZV5Sv62F/nTqFySLGzmOo8RsCXernSbVJVGGc="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/colord-kde-26.08.2.tar.xz",
+    "hash": "sha256-s6EvG6uILZqghXiJuTF43SwrRdMfmwaQE7TUGy3D3Nk="
   },
   "dolphin": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/dolphin-26.08.1.tar.xz",
-    "hash": "sha256-9WNf7/hOcHDTU0LW3vtG6bQv8cROOJZjX0vZ9D2pR8E="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/dolphin-26.08.2.tar.xz",
+    "hash": "sha256-i7G9/KsZ3WLXYlJw/GzDyBFFYA1nsFmfyf6J1xHMZzA="
   },
   "dolphin-plugins": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/dolphin-plugins-26.08.1.tar.xz",
-    "hash": "sha256-+e3EG7D8dduhrDKowV7zP7gVJ0DxC5AmXbxvFyTrkps="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/dolphin-plugins-26.08.2.tar.xz",
+    "hash": "sha256-6akhUjyxffedsnyB1sMdCL4feL2Tfck5TZqv0so6EUM="
   },
   "dragon": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/dragon-26.08.1.tar.xz",
-    "hash": "sha256-CwwVPzkYokoMeqNWAUZiAr/ciGX3TlNhlKz4wNIX3TM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/dragon-26.08.2.tar.xz",
+    "hash": "sha256-4FENZcWQAvX/XO7TVAsIKVK7Zb7hSQoG5o4k+w0QeUE="
   },
   "elisa": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/elisa-26.08.1.tar.xz",
-    "hash": "sha256-5qNvTGzYt3XMj2D0HclQ24bEUQfvdGcmFsjGg2Ea7ME="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/elisa-26.08.2.tar.xz",
+    "hash": "sha256-QyMxqEreaP1RmXTJHr14m/VnC5viTprMi13vMUCzCxw="
   },
   "eventviews": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/eventviews-26.08.1.tar.xz",
-    "hash": "sha256-bo/tGiy/qwrBDZtvXAhgYN4zQ1yZ0/NMdDc4bo9J6+I="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/eventviews-26.08.2.tar.xz",
+    "hash": "sha256-4cTpQ/Lny95VY5uzKCLfgDd/nTz/1fahxhjdkbt3EXo="
   },
   "falkon": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/falkon-26.08.1.tar.xz",
-    "hash": "sha256-dN+O69PRmDkqNeec7l1VS59I7Yil8+aQbK3tGzaYJX4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/falkon-26.08.2.tar.xz",
+    "hash": "sha256-9Z7QtvsSruWj7TEOSJEEuBXjWhkni9foD5xe9ERhbwc="
   },
   "ffmpegthumbs": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ffmpegthumbs-26.08.1.tar.xz",
-    "hash": "sha256-sCET/mzzGW7k1c/ln8TaUqYdwhtyfQhdIzyo/HqUvMA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ffmpegthumbs-26.08.2.tar.xz",
+    "hash": "sha256-azkEEoI0HVg+qpCxiStGrHDHCyTy/dnngsUJO6m6wDw="
   },
   "filelight": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/filelight-26.08.1.tar.xz",
-    "hash": "sha256-27OuvlGHG/DZptBs76vhoIGjMF09DSGyjgNozLSbgUk="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/filelight-26.08.2.tar.xz",
+    "hash": "sha256-yAJSG+9s3OUTqVw8R7algdC/Xfs8hSux0s0NfC5plRs="
   },
   "francis": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/francis-26.08.1.tar.xz",
-    "hash": "sha256-c/xIjMK/g11iuE9wQ/IWxDeyS09uUMn+VC4qhKehlKA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/francis-26.08.2.tar.xz",
+    "hash": "sha256-/FBMLHoqvCr1fiL2YwLs1RXSxAQlx6xg2u9LUKQt5QI="
   },
   "ghostwriter": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ghostwriter-26.08.1.tar.xz",
-    "hash": "sha256-WfDKbTHogdflqqdvOGri1Cs+TanPlZIkUms9Eq3dTvY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ghostwriter-26.08.2.tar.xz",
+    "hash": "sha256-A61dYEIFvGoz9tzQzEweBOfEpOC6iO8xaeKq+XHSFwA="
   },
   "granatier": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/granatier-26.08.1.tar.xz",
-    "hash": "sha256-wTFDkLyN79ctIHZo5OM1ka8myxGnnxh/PfmGj5q15u0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/granatier-26.08.2.tar.xz",
+    "hash": "sha256-InLB1knKrycax0kOyEnYMwHjxG4nUfeBZbhS29rL2sg="
   },
   "grantlee-editor": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/grantlee-editor-26.08.1.tar.xz",
-    "hash": "sha256-5GLxMHZtC40KyHJ3EbEb7/pUJufXON+qMD8cnt3XTw8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/grantlee-editor-26.08.2.tar.xz",
+    "hash": "sha256-2tuKEifOejARm0Jqgvug6rGM8I7qHsIMCdwQX/2DDsw="
   },
   "grantleetheme": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/grantleetheme-26.08.1.tar.xz",
-    "hash": "sha256-urjanGqzXcwuSoPmiQxTCZqtXexb5r+i0h3BJ7uEE78="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/grantleetheme-26.08.2.tar.xz",
+    "hash": "sha256-8dsYLUIb7KdsMpytAWzR8ETUCHM4FBYV1kavhfxjRjQ="
   },
   "gwenview": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/gwenview-26.08.1.tar.xz",
-    "hash": "sha256-Y4pDp046TTiBuEbBZ+j0JCNVjfMU0STRyCzvmNKde6E="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/gwenview-26.08.2.tar.xz",
+    "hash": "sha256-vG65YZba61h541Ubg05l4pZAnSJSgE7ib+3Ls3aCanI="
   },
   "incidenceeditor": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/incidenceeditor-26.08.1.tar.xz",
-    "hash": "sha256-tjjjQ9QpMWSsi9KQpk/BmVQkiMQXxKzR0sEO4ZjVzX8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/incidenceeditor-26.08.2.tar.xz",
+    "hash": "sha256-ct2mZmiBHmEt07Y7BHEw5KwkLZjzyCYqe4EPE8VhLHg="
   },
   "isoimagewriter": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/isoimagewriter-26.08.1.tar.xz",
-    "hash": "sha256-W0d8d1dAMCvuwNyTpkTV9mlqcSU3H7XMSZSTEhhDiA8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/isoimagewriter-26.08.2.tar.xz",
+    "hash": "sha256-jMWo3xSbMulHOmo9Q1WEDXf9gCENfpCumDKcW+nJ+VQ="
   },
   "itinerary": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/itinerary-26.08.1.tar.xz",
-    "hash": "sha256-L8Yzz4mxYITOxj8vq4AMBvVeXzCGok2AnIoZmQPN/jA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/itinerary-26.08.2.tar.xz",
+    "hash": "sha256-OnVi7ykL7Yi4cgiqVIXxD3eIXwltl2wJoXRfgA4Felc="
   },
   "juk": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/juk-26.08.1.tar.xz",
-    "hash": "sha256-rtu0VYlZpPtuhURh7UevqEygdyZCPJoiP46sOzOa+BY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/juk-26.08.2.tar.xz",
+    "hash": "sha256-qWZQc5tRkubXZ+4Nq1WCV9LQpZVD5rKctOzrnZJO64o="
   },
   "k3b": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/k3b-26.08.1.tar.xz",
-    "hash": "sha256-hMpKBkVTWH58apP/mymja/BcB90IJpvqQ/GrX/kjdPM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/k3b-26.08.2.tar.xz",
+    "hash": "sha256-BLuS3pMziM3+F8jTi9GSJWxrhowfoW0eZnlAXqb9Ou0="
   },
   "kaccounts-integration": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kaccounts-integration-26.08.1.tar.xz",
-    "hash": "sha256-exLcWMNoaQQozKpxUo8d/iMeuZ/DoiLPKo1s+T3Mu2o="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kaccounts-integration-26.08.2.tar.xz",
+    "hash": "sha256-HYsR+wEVH0pEyuUXuyGxB0DBMIVrmatCzv1y1JRdYso="
   },
   "kaccounts-providers": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kaccounts-providers-26.08.1.tar.xz",
-    "hash": "sha256-WdcFk6e4kXUA+mXujsbIdtMOoiE9GnpFSq/30dofzLE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kaccounts-providers-26.08.2.tar.xz",
+    "hash": "sha256-NW6Ou9Z5Oi9iMfUmJ31dOQuJeniMvgni5OXPNSvw0M4="
   },
   "kaddressbook": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kaddressbook-26.08.1.tar.xz",
-    "hash": "sha256-+zcyTbc3zNs/hoDtex8DrCRBiutvFUXnhIbCubBc3sk="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kaddressbook-26.08.2.tar.xz",
+    "hash": "sha256-jVk600RHHMmnsNPvnXpX1SmXRcWt7dBna53HDT5DI3Y="
   },
   "kajongg": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kajongg-26.08.1.tar.xz",
-    "hash": "sha256-wLylT7vPCXP9DiXurp9LVbEp4OOm4tcaDdw1A0ndNs8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kajongg-26.08.2.tar.xz",
+    "hash": "sha256-gUk+wwT/GcGJ/IEbH+zYjnSXhMHJAuYVhWUDfJ+Mz+0="
   },
   "kalarm": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kalarm-26.08.1.tar.xz",
-    "hash": "sha256-XqWcXtEmdouQzvnac3DTLgLwl+Xi4hQEVnNL0VDcWsk="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kalarm-26.08.2.tar.xz",
+    "hash": "sha256-uLaM9MIJA63s2s+GffD+PFOFk/ygUGo3Gf59JJ3ZF8Q="
   },
   "kalgebra": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kalgebra-26.08.1.tar.xz",
-    "hash": "sha256-6HQN66lrpNRweWlaNPQYUKCApjG6MY+riOnXRIJdkq4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kalgebra-26.08.2.tar.xz",
+    "hash": "sha256-vmyFUiApHTuFC/AwLxkoMIE1hxiJZ5T7HeGM1Wu2a10="
   },
   "kalk": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kalk-26.08.1.tar.xz",
-    "hash": "sha256-OmsLu4RzNdAdXuOjJOjgMLnhn66dc8zN41Ok9LXBwyc="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kalk-26.08.2.tar.xz",
+    "hash": "sha256-uwBizZ1VDVt38QBg5zmk/nDH1D9e9UygfwqT93oizhE="
   },
   "kalm": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kalm-26.08.1.tar.xz",
-    "hash": "sha256-5XidLkX2hfUEzF7t+PbnZn8V3NK1huaAG6SSGliwxdo="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kalm-26.08.2.tar.xz",
+    "hash": "sha256-rspSqo5cCU3yIt0prCt2cRMXtfSnJKclX3sfUaPFeZ0="
   },
   "kalzium": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kalzium-26.08.1.tar.xz",
-    "hash": "sha256-e1dzMRAQZl7R2n+HgqFLrtld7BFIQRXEILhO22mYA8M="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kalzium-26.08.2.tar.xz",
+    "hash": "sha256-zByzfvJ+jivD4R61EmC4fgXPDcN3VM+Yssu1ntB+Za8="
   },
   "kamera": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kamera-26.08.1.tar.xz",
-    "hash": "sha256-OoGIPgaImjrv2X2op7eg0Oz+t1AdBowl5Z+mBpIuXhE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kamera-26.08.2.tar.xz",
+    "hash": "sha256-Wwqnbs4tiUkXBPdpQDNSo9jeJpnIWoP5QQaRA+5evgI="
   },
   "kamoso": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kamoso-26.08.1.tar.xz",
-    "hash": "sha256-/Taj+2gblDxN78S2rNTEOQqs83Otyz3w1MTxcUMgfQI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kamoso-26.08.2.tar.xz",
+    "hash": "sha256-wm59AL0V7tuqJSaUz5yZHXmVv9Ld0sOanPGb5zpt7R8="
   },
   "kanagram": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kanagram-26.08.1.tar.xz",
-    "hash": "sha256-fTp/ezJDWjMsj24CEKz6Lo02ovmm5zxAJFNzQp1o/CU="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kanagram-26.08.2.tar.xz",
+    "hash": "sha256-PT1FM8BmjAudG/IvHRDNFy1u9+C4P5bG3POh/BKfi9o="
   },
   "kapman": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kapman-26.08.1.tar.xz",
-    "hash": "sha256-SxZ7U/UPBDl9H5e6pREzJ4RysFl9uV3YniF7gZJny3g="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kapman-26.08.2.tar.xz",
+    "hash": "sha256-u8ZEjnugyEH6rhhoLqB8Dyxo6nDrSMSxiLWBoONvQ0o="
   },
   "kapptemplate": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kapptemplate-26.08.1.tar.xz",
-    "hash": "sha256-KEuIiyrAg+eshuGMfdeeSLT2osofDIUysilKKDlirqc="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kapptemplate-26.08.2.tar.xz",
+    "hash": "sha256-H6BYCIY9+XaClZKA63s7xSVQmaEOFQfmbb7VCoPzBSE="
   },
   "kasts": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kasts-26.08.1.tar.xz",
-    "hash": "sha256-F1uc/IN8bKWzsxkJCI4YztX9qIWuGJemESNccIcmRRU="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kasts-26.08.2.tar.xz",
+    "hash": "sha256-Znw7+8z6Yqasdhrhfw7mF/D450gD4TSTEGeUDRonjaE="
   },
   "kate": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kate-26.08.1.tar.xz",
-    "hash": "sha256-t9aQdh43wptCU3XuQrlZtZqd5pN4nehuD7gmus5bPX8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kate-26.08.2.tar.xz",
+    "hash": "sha256-b60IAyNiMA2N5kbG1F8R2scsnHxt/qImHIRKQqF6hlI="
   },
   "katomic": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/katomic-26.08.1.tar.xz",
-    "hash": "sha256-9zL868DomP8gOH58rORXoeWKhpABPh8nuP6vZSCxNrc="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/katomic-26.08.2.tar.xz",
+    "hash": "sha256-0L5bXz7/cJj4N7kA7h++ppbW1Q30AYgvdthJUE/GJLY="
   },
   "kbackup": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kbackup-26.08.1.tar.xz",
-    "hash": "sha256-45ZX3cbPSx/n9DEAv9SxtwKFeigLgSVZTQfxl5qSM2g="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kbackup-26.08.2.tar.xz",
+    "hash": "sha256-sHC0VZje/612Lu5gqwd2zRCxHHKRmVo4mWXIq0forc0="
   },
   "kblackbox": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kblackbox-26.08.1.tar.xz",
-    "hash": "sha256-0KkgGslS5WaGvYoyB+orlIHSyzEIiHH0gJ0ELdXjjoI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kblackbox-26.08.2.tar.xz",
+    "hash": "sha256-cuq4y39QWGGTv9Op+BBFC9dw1diU6GfhgaqGqIlpqiE="
   },
   "kblocks": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kblocks-26.08.1.tar.xz",
-    "hash": "sha256-zCW2Mc9ExtcNDm5pOOtStEeyKz4ttP7kkWtf+MORhME="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kblocks-26.08.2.tar.xz",
+    "hash": "sha256-FPB3DCqZVdlit9Wn8TR+fzPCaUxh0/STGvepTnn3io8="
   },
   "kbounce": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kbounce-26.08.1.tar.xz",
-    "hash": "sha256-Ioij8rYwvGDMjjzbxlOWBTxhoDA++s9UokSb0mK/NjE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kbounce-26.08.2.tar.xz",
+    "hash": "sha256-CaemqqViRHXacGpN4NUWL5oF3xS5cXMOA/Tm/OiUJN8="
   },
   "kbreakout": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kbreakout-26.08.1.tar.xz",
-    "hash": "sha256-CR3HfbhaEYGNaSd4cN0Yh1rqY+hgeLK1xGaIIRhJLxs="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kbreakout-26.08.2.tar.xz",
+    "hash": "sha256-Q0t4pksGR4PVhvgDr2I1JRloHMC3Dx632EgGqOaJwfM="
   },
   "kbruch": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kbruch-26.08.1.tar.xz",
-    "hash": "sha256-HZ4aAgXjPQgUFReo/6CN+qMkB5XnU94780HvMnyG0CQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kbruch-26.08.2.tar.xz",
+    "hash": "sha256-P/pWZ00TQ2QUxKUJe2Hr49rv2QGblx1HoCujzzZ9+h8="
   },
   "kcachegrind": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kcachegrind-26.08.1.tar.xz",
-    "hash": "sha256-F5dTyxiE+60K1DUX72YN2kzusWG+dB/NVFU0hdf72FI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kcachegrind-26.08.2.tar.xz",
+    "hash": "sha256-ZBqAn3ulqXY3ggIitsf8Y517xdShA2xpxIhoI+2wZwo="
   },
   "kcalc": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kcalc-26.08.1.tar.xz",
-    "hash": "sha256-JNewfcrG4kg1TopAMsyRNA9MojM/g5ZICK36RLS64JY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kcalc-26.08.2.tar.xz",
+    "hash": "sha256-3ph+jHu9Jh6FirQACJ0zPmXFVY/K04QhSzCXRG/5Jfo="
   },
   "kcalutils": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kcalutils-26.08.1.tar.xz",
-    "hash": "sha256-qNtFJ7uY5xUq2hhKKpmLuI9E+XW4xL2gkHo+5WxSVhw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kcalutils-26.08.2.tar.xz",
+    "hash": "sha256-XlyocmeGfyA6X/2HyI4auXiEtm+B/05s6NDWwIegxFA="
   },
   "kcharselect": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kcharselect-26.08.1.tar.xz",
-    "hash": "sha256-+8Cn+f+qxJ8fIGnQHUfjGl7t6ZMuEyQ3RGW/WMcnqJY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kcharselect-26.08.2.tar.xz",
+    "hash": "sha256-zlApmhEfim40alLL9l13yQ2ZH7lMUhmhnTOeF6az+ps="
   },
   "kclock": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kclock-26.08.1.tar.xz",
-    "hash": "sha256-YKGjBIv11Qjf5t+/DMcPmmBB0zR29XmiPcZzJTaKjec="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kclock-26.08.2.tar.xz",
+    "hash": "sha256-hxGKNvqjwk2+yFdpVE0W9zo1/tZe8q/hFge6ZCfYEHw="
   },
   "kcolorchooser": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kcolorchooser-26.08.1.tar.xz",
-    "hash": "sha256-f6Ky1eVS2CBZIfJd8ak1nWTOufeETXzzUb9FyjaFCkY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kcolorchooser-26.08.2.tar.xz",
+    "hash": "sha256-29IewSoiDE87w9353DUTs44g8eyl2SlhpjXMf++C2s4="
   },
   "kcron": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kcron-26.08.1.tar.xz",
-    "hash": "sha256-lXe2u4N3oLIuCFa8m5y8M1ZyNbWfe40QvP1Of0AbolE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kcron-26.08.2.tar.xz",
+    "hash": "sha256-MTdRiqpxCkb/CXTx8gYIS53eYI8+vJ8/SMBq1HjTDes="
   },
   "kde-dev-scripts": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kde-dev-scripts-26.08.1.tar.xz",
-    "hash": "sha256-zmjS1ak/pnZefPL8vzIn207Mt2FFNtshjsIqO+79ptA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kde-dev-scripts-26.08.2.tar.xz",
+    "hash": "sha256-WjfKCF2UMJ0GPigzyrGMcRUUEnerTIjK3qBc5SJO4Dg="
   },
   "kde-dev-utils": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kde-dev-utils-26.08.1.tar.xz",
-    "hash": "sha256-B4pYkCvs6wbStIysqRZ8Z/5aS8H1XEmrepby1uTKzsg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kde-dev-utils-26.08.2.tar.xz",
+    "hash": "sha256-NRgMjLWLVgTipMCCjMmoZoV9IsQFvPSqIz5Wkt+lWYU="
   },
   "kde-inotify-survey": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kde-inotify-survey-26.08.1.tar.xz",
-    "hash": "sha256-a41pEhCYq8pEbOLNnQicvxd6+6d0aYnDgTh6k3vRn5I="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kde-inotify-survey-26.08.2.tar.xz",
+    "hash": "sha256-8g2s64X5ReqP/jO24y7qsmDagPp5MyzJm656WkeuZ0E="
   },
   "kdebugsettings": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdebugsettings-26.08.1.tar.xz",
-    "hash": "sha256-ngpk0OrMabS2HD6NJ9LjTHxHjhp8SxEfnj/LgwGK8qA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdebugsettings-26.08.2.tar.xz",
+    "hash": "sha256-3C9FqawAAsbrbfxZEzJGD9Api5cOc7+9vJgEhMnWfmE="
   },
   "kdeconnect-kde": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdeconnect-kde-26.08.1.tar.xz",
-    "hash": "sha256-Ku1U7Na4ipHQR3FLOE170g0KjYvzmZI8c881CTcrNuA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdeconnect-kde-26.08.2.tar.xz",
+    "hash": "sha256-79nVje6mhX8Y0Md8i8aBkoOag+TUpRj8gppyVFmj26U="
   },
   "kdeedu-data": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdeedu-data-26.08.1.tar.xz",
-    "hash": "sha256-32oMyt/a3mIf4pSN6QriPMPiVIDWH7qCeaBshgOY2pA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdeedu-data-26.08.2.tar.xz",
+    "hash": "sha256-PS8RNL6gIKDSN9GG3Dsw72n2wxOiyjHQILZ5e96uGBM="
   },
   "kdegraphics-mobipocket": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdegraphics-mobipocket-26.08.1.tar.xz",
-    "hash": "sha256-aexQdrAjMvI9ls/XtWCucWcmv6sphM4CheCmfBJwUio="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdegraphics-mobipocket-26.08.2.tar.xz",
+    "hash": "sha256-dx+2NDF3zJthq4P9ptMu0+h7V94M4nRM6GsA+EiLYwA="
   },
   "kdegraphics-thumbnailers": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdegraphics-thumbnailers-26.08.1.tar.xz",
-    "hash": "sha256-36X/h2dOslX98l+n5a2+84f8cS/p4RgP5tzO0TjzCS0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdegraphics-thumbnailers-26.08.2.tar.xz",
+    "hash": "sha256-LRaQfWMLzlCxsHLy810MV3wXi3lNzIAURDEwy7Uu1ig="
   },
   "kdenetwork-filesharing": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdenetwork-filesharing-26.08.1.tar.xz",
-    "hash": "sha256-rdLPZDB0zWH7qZnG4so2ODkcXWCExTmrSHBo3OUqMkc="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdenetwork-filesharing-26.08.2.tar.xz",
+    "hash": "sha256-SArANNEYYRHdxlLhrqQZuY4y4U1dEUKR6DSyyz9wR10="
   },
   "kdenlive": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdenlive-26.08.1.tar.xz",
-    "hash": "sha256-ig4sxkUd5pAf7HeKi20AFlOZh5IzomTKW7GxsoMmZRM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdenlive-26.08.2.tar.xz",
+    "hash": "sha256-EBnNojQppSbjotvdLsk0Bv7wyJyiQ68W36Fqya6Ka/g="
   },
   "kdepim-addons": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdepim-addons-26.08.1.tar.xz",
-    "hash": "sha256-CaYE5Gy6zeDMmYSOGPUa5kAZOCvrHaEelDGbxIzIk30="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdepim-addons-26.08.2.tar.xz",
+    "hash": "sha256-0B6pm255OPBfDTtjMsYOGkFIoUiD8bSKzWmVHZXDncI="
   },
   "kdepim-runtime": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdepim-runtime-26.08.1.tar.xz",
-    "hash": "sha256-UkkQzGa4J5wfqOulF+xjEh5LdMzL/gVJ1z3fXP1u6Dc="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdepim-runtime-26.08.2.tar.xz",
+    "hash": "sha256-6eJ0Zfqf390Gj/8Y5S9iEYx232K0TkmpafiR1rRxfho="
   },
   "kdesdk-kio": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdesdk-kio-26.08.1.tar.xz",
-    "hash": "sha256-av/Ms0k1+FRQnZLBXF3rgqKsWo0KOrxASBNSC3LLJ1A="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdesdk-kio-26.08.2.tar.xz",
+    "hash": "sha256-1uf8Pl97a0MjNwdMkfryKa7sFKEVl8Vy7xLpKuDRSNk="
   },
   "kdesdk-thumbnailers": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdesdk-thumbnailers-26.08.1.tar.xz",
-    "hash": "sha256-BtRVErNvZXvYXSAKxoysOfnVdPtNjhyrOAsMu436KUA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdesdk-thumbnailers-26.08.2.tar.xz",
+    "hash": "sha256-AdZ6cpEg7wXrRja1SmUYZv5RyMrkC4x1iuIHIIleyFw="
   },
   "kdev-php": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdev-php-26.08.1.tar.xz",
-    "hash": "sha256-y7Vm4AM1FT6CS7ayD49NtVTisiTx3FA17H5GZb6/HV0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdev-php-26.08.2.tar.xz",
+    "hash": "sha256-Q+4JfFlZm3zq2vgf/s4rxVhEKCHxWKXI7CQfXzSu0rs="
   },
   "kdev-python": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdev-python-26.08.1.tar.xz",
-    "hash": "sha256-sTTgtYMHCZtJ3TBD1dGZ1f5YnlQzlcPHoeZZZf0/Sz0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdev-python-26.08.2.tar.xz",
+    "hash": "sha256-XofrEU9OvOuK3rKKJRZcUik3AqacE+8uX7fxiyCwprA="
   },
   "kdevelop": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdevelop-26.08.1.tar.xz",
-    "hash": "sha256-3XeSHX5AO/u2C/qKeZii4sHrU6t7SxovilI2BJPFhqs="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdevelop-26.08.2.tar.xz",
+    "hash": "sha256-8XoGTdbLjLvVNFs8Dszf8QLFf3rkSEr/zbFyycrOXeo="
   },
   "kdf": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdf-26.08.1.tar.xz",
-    "hash": "sha256-mJE+r0WQD8cY2P89Zf8NBBJuu8pCPl0/cXAK67xQ44M="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdf-26.08.2.tar.xz",
+    "hash": "sha256-nB+NbuCfNVBfFWLk5YAwOku/ZQWTadSpos4Q9R70m64="
   },
   "kdialog": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdialog-26.08.1.tar.xz",
-    "hash": "sha256-5xQsgS0rSyAqvRK+oFT4No/bqbsFUqn0bTp9coMznHI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdialog-26.08.2.tar.xz",
+    "hash": "sha256-7Upv3igy0sAmXIVbKocaayu1oioZSe2u1n9E29qEvyA="
   },
   "kdiamond": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdiamond-26.08.1.tar.xz",
-    "hash": "sha256-8z2Y4jZwUnEgzMIU79x538mWP+oHEsiRnIXX9Lftl9A="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdiamond-26.08.2.tar.xz",
+    "hash": "sha256-xqc+ttEBYjyc19OsDqkVXG4lawxtt95KLICTEK3ScQk="
   },
   "kdominate": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kdominate-26.08.1.tar.xz",
-    "hash": "sha256-s1YlivVXkH1Pog8/xQ2JRLJrr5rEQHCq+K/0az6nM3U="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kdominate-26.08.2.tar.xz",
+    "hash": "sha256-cuAufSBl8gNlvEriRkmoEOAmMrPsXEz/IghUtosfzj8="
   },
   "keditbookmarks": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/keditbookmarks-26.08.1.tar.xz",
-    "hash": "sha256-0cT22DdJDlvebd6gyh3lcmzFEbD3pSKiVCXl8Dh6I2U="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/keditbookmarks-26.08.2.tar.xz",
+    "hash": "sha256-VMNMJSlnZ9fng1luTeMzyD/SofPKBK9wqh+5h7134xk="
   },
   "keepsecret": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/keepsecret-26.08.1.tar.xz",
-    "hash": "sha256-oXonfrg2HLkR/IE8ksnoEyyl9bAtqhwcIutaRYvQOak="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/keepsecret-26.08.2.tar.xz",
+    "hash": "sha256-nfx4iSfFNsCjdTf/seS2tODb8rHja/tfvMXcxyWgUd4="
   },
   "keysmith": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/keysmith-26.08.1.tar.xz",
-    "hash": "sha256-P+liqYpKve9x05ONi0YHZKdIxahQQF8ke2JHa6XJZ20="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/keysmith-26.08.2.tar.xz",
+    "hash": "sha256-wExTYuPVCUekF1Qi8M+YVtMhhxH0PaW4vxhk2v7K4lY="
   },
   "kfind": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kfind-26.08.1.tar.xz",
-    "hash": "sha256-lG3xjnMKW5fEIYFhY1M7NRGq42HWnk6YVtxbn1Sb6K8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kfind-26.08.2.tar.xz",
+    "hash": "sha256-lkDnzWR9olxLWxVJAW9CSj1bcidRsjNm1xCEnNFNBcU="
   },
   "kfourinline": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kfourinline-26.08.1.tar.xz",
-    "hash": "sha256-yOGIyDBeDlIC3EDq9bCgBT0yAXKYYpJ0WF0EtqH5/Rs="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kfourinline-26.08.2.tar.xz",
+    "hash": "sha256-Nta2kbfJ1FIApyX6pw8tq+OyrlPymTZ33j/aDkRbHLQ="
   },
   "kgeography": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kgeography-26.08.1.tar.xz",
-    "hash": "sha256-9V7nD0QOJCDCMG5D4bpj1RVXzz9pPArAf7GeGX3bbAA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kgeography-26.08.2.tar.xz",
+    "hash": "sha256-/ee9nidXhuYBGDkM8NEGlkE8QE4HcltCBVns26+q7k0="
   },
   "kget": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kget-26.08.1.tar.xz",
-    "hash": "sha256-DUTZVCqgChtnIPYxnTXZfHAz74NMnL57XZIkUlKl6UQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kget-26.08.2.tar.xz",
+    "hash": "sha256-OpnHhZLh1TlAACoOV+TdP8BY3Es69ro3K3f4Ejx3MK4="
   },
   "kgoldrunner": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kgoldrunner-26.08.1.tar.xz",
-    "hash": "sha256-f5bc98rrBT7m3FnnlboZlFO7EGI2XHihZdh/55DRuNQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kgoldrunner-26.08.2.tar.xz",
+    "hash": "sha256-rrfoLTFjkV4Ek69NnPgEXh9eXLmKQz7xNpe+N0skYtU="
   },
   "kgpg": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kgpg-26.08.1.tar.xz",
-    "hash": "sha256-drcfqFPiTWq1IcqvDhgPrKBqpaDkEDx4pZvJMvTFU4E="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kgpg-26.08.2.tar.xz",
+    "hash": "sha256-MdnJjjU4gu/2uCGFcu7BkY9/tNHUts5ZWgLId749mFw="
   },
   "kgraphviewer": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kgraphviewer-26.08.1.tar.xz",
-    "hash": "sha256-CzVOqct0rQt2tbBYZbgiPRoyx7atu6stTMrHfiGvH50="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kgraphviewer-26.08.2.tar.xz",
+    "hash": "sha256-KEGvjCIo+TP+vQw66JkjaQkjspt7mg4Psuvux00VMXc="
   },
   "khangman": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/khangman-26.08.1.tar.xz",
-    "hash": "sha256-CJvQMYtBNHHsrfjEVoYCxU15tahFQK0USjgvnG0K9I4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/khangman-26.08.2.tar.xz",
+    "hash": "sha256-MdWk1MWb8SM2wnxBdaYDJ8nKr3tFlnCPQh5ynj6RYpY="
   },
   "khealthcertificate": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/khealthcertificate-26.08.1.tar.xz",
-    "hash": "sha256-IQO9XQVf+NUcjaiwmzhVJ9m2H7ra4d5fqi2OUlHhl0U="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/khealthcertificate-26.08.2.tar.xz",
+    "hash": "sha256-MoqFfJwmWc4DP5PCCXuFJj2XHeYsnOoKIKjJJ9rP9dE="
   },
   "khelpcenter": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/khelpcenter-26.08.1.tar.xz",
-    "hash": "sha256-BhvRqSmxdc81yYMPEwax2o3Jyzxw2cNxo3Z/R0Ae3Po="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/khelpcenter-26.08.2.tar.xz",
+    "hash": "sha256-O+NBe4Mm7kmgLoOmGHaY13cgf5fS7YlzszdVJHmOtEw="
   },
   "kidentitymanagement": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kidentitymanagement-26.08.1.tar.xz",
-    "hash": "sha256-r9KFusjOheh7nwZnJCMxHimc51zhuvRyClnGXktNI1o="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kidentitymanagement-26.08.2.tar.xz",
+    "hash": "sha256-8USPmrDeHqpailLlk4AExhcQBRzimUzDttHbn6FZwgg="
   },
   "kig": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kig-26.08.1.tar.xz",
-    "hash": "sha256-3Tl4sE4KHjXsQPZ2BS2bpIWDDmaf3mK+2qixuCpuWh8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kig-26.08.2.tar.xz",
+    "hash": "sha256-a945lCNITHTO7iqsIoQbp2G4LX44i8Cm62lxC9jvyqI="
   },
   "kigo": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kigo-26.08.1.tar.xz",
-    "hash": "sha256-7KHGX7LbLiLSQl8mllAQpxCdeDFfyjfikqhW+KLCz7c="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kigo-26.08.2.tar.xz",
+    "hash": "sha256-6tQAlhAKEMVktIANhBvqDreRTZBM3olnficmEmYnhMU="
   },
   "killbots": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/killbots-26.08.1.tar.xz",
-    "hash": "sha256-NG8B0mvzg64B5tEYsGh8i1aWBwegl6NFdZYgseL9xn4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/killbots-26.08.2.tar.xz",
+    "hash": "sha256-x387AQ2NOxGrAr6iGIc3H3CRyqUVyKwNLjOZzKMNj4U="
   },
   "kimagemapeditor": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kimagemapeditor-26.08.1.tar.xz",
-    "hash": "sha256-mTXwnbX56sm/60Aq5tS/zn8/UU3LOh2fqCZeXV8wsfA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kimagemapeditor-26.08.2.tar.xz",
+    "hash": "sha256-puTf0gjEKYR1jOcBhcQJkDKCIMNlShTGrWipYy6+jLc="
   },
   "kimap": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kimap-26.08.1.tar.xz",
-    "hash": "sha256-2tyh0wkLxgCZgzO64AbYBi43TvRtaZ+jCPUu7gDpbwE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kimap-26.08.2.tar.xz",
+    "hash": "sha256-cxX8sMCyEydTeCKbezGkI5rNOY/79o/UlMs6pmKlHpE="
   },
   "kio-admin": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kio-admin-26.08.1.tar.xz",
-    "hash": "sha256-c4l2WujkSVI0vXLwYtXoehaTYKU4DGB472hx4UA8s9Y="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kio-admin-26.08.2.tar.xz",
+    "hash": "sha256-8Sr/mJE8kebragnK/e2+o+4uQ6bVWejsmNC3K1TMMuo="
   },
   "kio-extras": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kio-extras-26.08.1.tar.xz",
-    "hash": "sha256-gFDD3TP+0Gpg3aggX04BNNOqyV8GR7HZwFQZhFNBOXw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kio-extras-26.08.2.tar.xz",
+    "hash": "sha256-tfyYVS7qH5J5+x8Dx+P/s2pG/93Qvwu6mGgzHYxGHm4="
   },
   "kio-gdrive": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kio-gdrive-26.08.1.tar.xz",
-    "hash": "sha256-zhqRJ37fJW6fxqkPvEhtq9lRsynIHRyTKLD6O/BkdMg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kio-gdrive-26.08.2.tar.xz",
+    "hash": "sha256-uc5NEONNBgdH+zNGqMTTh1p+2HwhA1sUO/sUEBOaS0M="
   },
   "kio-zeroconf": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kio-zeroconf-26.08.1.tar.xz",
-    "hash": "sha256-0uxb/5hc2PSXhz3CJtAvCb2BxqNwkNYehWA1d7LVs0I="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kio-zeroconf-26.08.2.tar.xz",
+    "hash": "sha256-vddJz6fU/KESQTz4RMlhnwMa2wJb1NSPn1ddWvrVOqI="
   },
   "kirigami-gallery": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kirigami-gallery-26.08.1.tar.xz",
-    "hash": "sha256-hZl7nbg6VMY0/hFolQcgUJB48ynCB83Zvv5g4uKThpM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kirigami-gallery-26.08.2.tar.xz",
+    "hash": "sha256-dUV/jA6TWiMkajYC692FAppBHoCOIHLdYW5OqFPKMic="
   },
   "kiriki": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kiriki-26.08.1.tar.xz",
-    "hash": "sha256-4JKjA14Ro1RDxWh0NrTjLRHwGjIPIyYv9h09jJj6/nQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kiriki-26.08.2.tar.xz",
+    "hash": "sha256-AAKHF68tvL2m7T2VWKoeAT2BGlyWvMLQpoFGXfFgLBs="
   },
   "kiten": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kiten-26.08.1.tar.xz",
-    "hash": "sha256-aLYbyooHwLm/CoElRLpG6NUreZqdwV+tWyXmvrgOTNQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kiten-26.08.2.tar.xz",
+    "hash": "sha256-7gfjRQ3YNfhuwVv9vADQsU6NMDC0Fz1mUPGiPSYTvJw="
   },
   "kitinerary": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kitinerary-26.08.1.tar.xz",
-    "hash": "sha256-CWn1WKkSUG1SoGpMoQpS87QA6Gcf0UUe/ht0srW+yQc="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kitinerary-26.08.2.tar.xz",
+    "hash": "sha256-Xh8K7sdodHqOXpPS4HWfoiDzcZHJzhyj/6FYmKmKH0M="
   },
   "kjournald": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kjournald-26.08.1.tar.xz",
-    "hash": "sha256-doBnxAXk8rLLUn/9rg3Cf8MRrMGRxcyF+wEI9fnHNgk="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kjournald-26.08.2.tar.xz",
+    "hash": "sha256-+s47D4sqJSuuaF9u3AYHdurUATPPDdwXGWYhiElXnac="
   },
   "kjumpingcube": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kjumpingcube-26.08.1.tar.xz",
-    "hash": "sha256-YaXkcynuKVgkylTri5uhx1qYQ1ghroXaO9HXGBuQGY8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kjumpingcube-26.08.2.tar.xz",
+    "hash": "sha256-ZHDMSegNTzQ7JeQB1Ur4TeABOFJWWfzWv2t10QXcjXY="
   },
   "kldap": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kldap-26.08.1.tar.xz",
-    "hash": "sha256-5L54JUz9GZdlRK0QmBuuWqzdlrd4qeqkzsKL4jNyJQU="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kldap-26.08.2.tar.xz",
+    "hash": "sha256-F/s+KJaSWZtqoK0sPUCeE/Utq81ic1ROtWjPbwJbrFk="
   },
   "kleopatra": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kleopatra-26.08.1.tar.xz",
-    "hash": "sha256-8Fq9HyjFxhsMWNlqMf/PigBcD0JkqsbYZhpmh2iPx1Y="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kleopatra-26.08.2.tar.xz",
+    "hash": "sha256-s0gpBMCbrFOUsnQywfkbZoYOn6uzO0gwLCQIbXZybF0="
   },
   "klettres": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/klettres-26.08.1.tar.xz",
-    "hash": "sha256-Etjs0NGkR12Go/J5w9CzcqzF1SO5vtbyMTkq+hagBeM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/klettres-26.08.2.tar.xz",
+    "hash": "sha256-VgToypHHGasvVNwtTWTjnCLb2NCiYzxqZEZfoJMpzEg="
   },
   "klickety": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/klickety-26.08.1.tar.xz",
-    "hash": "sha256-tdTVPzdXmpwCndsS1ObCTq+F+8DjAoisZefOEm9C2fM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/klickety-26.08.2.tar.xz",
+    "hash": "sha256-cU8JwJNMxdBLB9slc09jWil3tyLEr5JUIBkLSjEHqqI="
   },
   "klines": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/klines-26.08.1.tar.xz",
-    "hash": "sha256-MU4+oJ9/sckd2x9JX+Zi75XZph/umUWIOWfTSXDAcTw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/klines-26.08.2.tar.xz",
+    "hash": "sha256-xBcbMjaQth9trunUuTTzcLKNiZUFyaVf/deF5T70490="
   },
   "kmag": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmag-26.08.1.tar.xz",
-    "hash": "sha256-fmt9KbvEkraX8iqae9G3B9nP11WdpG9U+Avglqa/jyw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmag-26.08.2.tar.xz",
+    "hash": "sha256-H2KvP5afl9Ms3a+0bgkws0aqIWiuz/nL3WdEf2t7CII="
   },
   "kmahjongg": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmahjongg-26.08.1.tar.xz",
-    "hash": "sha256-++foCKo06ruyxcD63kqmATouw51U4f4zzUv/XeXMD3Q="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmahjongg-26.08.2.tar.xz",
+    "hash": "sha256-0QS8ZRfNRZz2cXheYYz7eMFWVm1DCJAS2Nj1dFnaw6E="
   },
   "kmail": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmail-26.08.1.tar.xz",
-    "hash": "sha256-LlA10PQhn37HehhZ1IPo+QJmPbm8wcL90KKkM3zHv4k="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmail-26.08.2.tar.xz",
+    "hash": "sha256-EHxbOkxgUlD3YHPAHg6Otzz6yWm9hT0uH93QEclPTng="
   },
   "kmail-account-wizard": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmail-account-wizard-26.08.1.tar.xz",
-    "hash": "sha256-Ss40ipbhCAiC3bdoryQU2oKZcnsR+U0zbx9llKNn7Is="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmail-account-wizard-26.08.2.tar.xz",
+    "hash": "sha256-EsgAEceb2d96RS2REIb+YxZOSlH9wnScNmtRQEshqYA="
   },
   "kmailtransport": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmailtransport-26.08.1.tar.xz",
-    "hash": "sha256-KiJ8ARpU04thwz5qfQ17SZF07TXtTx3VsFqziv2kdhQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmailtransport-26.08.2.tar.xz",
+    "hash": "sha256-ja5j4G4gFPA7fmACqNz5vFMjFzrA4SpmzmPLcar+yss="
   },
   "kmbox": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmbox-26.08.1.tar.xz",
-    "hash": "sha256-S9oKeJ4BDTg9t6VilJQYU8wth43dV7M/Hgja6ycUp1s="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmbox-26.08.2.tar.xz",
+    "hash": "sha256-pLCJFVhNC37F+iitrh6z0LxjodlfFeQL+uUpUF0DB6U="
   },
   "kmines": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmines-26.08.1.tar.xz",
-    "hash": "sha256-AJf9PxcDP5qK1RjOYTzrCSBmijx/1jIa9qsY+iwFgHQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmines-26.08.2.tar.xz",
+    "hash": "sha256-uI46jn496ssvwRPZfezrBWYtGIqWOdUTrNNKKojSXqg="
   },
   "kmix": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmix-26.08.1.tar.xz",
-    "hash": "sha256-5Q2bYZCwdFnrFkhf3UhZX6bsvBdhkg6LZn2a60rembQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmix-26.08.2.tar.xz",
+    "hash": "sha256-JeUqL1E6/ew7bHQr1aJ58ie8/hdFVdyyiLbGHgiAkaI="
   },
   "kmousetool": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmousetool-26.08.1.tar.xz",
-    "hash": "sha256-dJaLm3rJzkeDjlFqd0AqHafPS74o8pxJLmMWrPQ2Z9A="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmousetool-26.08.2.tar.xz",
+    "hash": "sha256-Xql+wEYwJa3MU4zfFD8wUvG/X/Dk6N6XJAV4h/GmDGA="
   },
   "kmouth": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmouth-26.08.1.tar.xz",
-    "hash": "sha256-Uy3id/J8EaYxFErq1Wh+yMqo3I5ATOMZ/03nvGadlkg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmouth-26.08.2.tar.xz",
+    "hash": "sha256-QchjWRxEZX0m7SQSkt1o5kHRUyay0KPkJaHnecFiPPI="
   },
   "kmplot": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kmplot-26.08.1.tar.xz",
-    "hash": "sha256-7ufhwt/i4aLjeIcZKbtwyYRmQpFSa5PI8phLCcEuPxs="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kmplot-26.08.2.tar.xz",
+    "hash": "sha256-eCC2Dzoxht5iaxwa9sAQJw3QAarNWgaRSUkSDNlhM88="
   },
   "knavalbattle": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/knavalbattle-26.08.1.tar.xz",
-    "hash": "sha256-QqWNscStbds9ON9jR6ncJFRHO3zToxB0KycN68ESt+4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/knavalbattle-26.08.2.tar.xz",
+    "hash": "sha256-QYyqTus/acipNapF2R+mgTA/WR/RRDqmRbszeG5aDg8="
   },
   "knetwalk": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/knetwalk-26.08.1.tar.xz",
-    "hash": "sha256-+dpwjTPB1/TdsMC+0daio6+NRtSW51dmItYXiiE31w4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/knetwalk-26.08.2.tar.xz",
+    "hash": "sha256-v7+3IHImWBuVY5G0oZPrhKNE5lmIlCScE/MI5sAv6Xo="
   },
   "knights": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/knights-26.08.1.tar.xz",
-    "hash": "sha256-iAi2iUcV53ruE7hrJdE/EnfJ+n3qaW/uW/d28A1LvbM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/knights-26.08.2.tar.xz",
+    "hash": "sha256-M5wSWaguDhK7ccpReNFFQkfQpLI/JkjA+rBSYfmK898="
   },
   "koko": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/koko-26.08.1.tar.xz",
-    "hash": "sha256-OvrpsQMVDiCTwiF3nDLg0s4OgpXPOeT1m7QKEZROjA8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/koko-26.08.2.tar.xz",
+    "hash": "sha256-9/zg2IWsU93T/DDUQ8v/aUtUMusHRe+uBVbb/icMWDA="
   },
   "kolf": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kolf-26.08.1.tar.xz",
-    "hash": "sha256-2hNzqAkmKkIg+e7TvMry6kHW0ewkLgDnbsPrE75D3pM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kolf-26.08.2.tar.xz",
+    "hash": "sha256-ltNMPkgb4yU2U1/gHaPE4UU2oppattPEVSoXxZelHcg="
   },
   "kollision": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kollision-26.08.1.tar.xz",
-    "hash": "sha256-gpNJwtlFHhy2kVrO50/NIs/nAOP/EUqzukNEHQbBALI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kollision-26.08.2.tar.xz",
+    "hash": "sha256-JpaxrD6NQvLUuyKb2aw5jUapfZSMaxiolBpbKHWlNP4="
   },
   "kolourpaint": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kolourpaint-26.08.1.tar.xz",
-    "hash": "sha256-4q4wH+teDMt2NEIbfjIICFkPz3xb9MTrPGDYe9aMrKM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kolourpaint-26.08.2.tar.xz",
+    "hash": "sha256-HN5gzg1/TDlituB1Xwg10NGi/ydeSBEL5wzfzNpas3I="
   },
   "kompare": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kompare-26.08.1.tar.xz",
-    "hash": "sha256-C/ZW2bq2S3EKfcREWMuhPUr74JrP+Y/2MoDv3seVDcw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kompare-26.08.2.tar.xz",
+    "hash": "sha256-sb7p31hz74F0bYBpJVwobADK4Xm7irOIcPYWgG9ht3Y="
   },
   "kongress": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kongress-26.08.1.tar.xz",
-    "hash": "sha256-LCWRKxihi7D0p2Twa9u9OSufi0Cq4SLjeedkIZQRdt8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kongress-26.08.2.tar.xz",
+    "hash": "sha256-oRiVXPAp1OZxs5bzg6sPSwc0oKcxyM5L9pDRX2jPAgk="
   },
   "konqueror": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/konqueror-26.08.1.tar.xz",
-    "hash": "sha256-2XSFP8FKNW52rHkBxycDI7+To45a5EcLCjLkt0mFTM0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/konqueror-26.08.2.tar.xz",
+    "hash": "sha256-3xPM8DULiYrTXBLxWldCKXiJRfWaNSQy2Qrhrpt7Jzs="
   },
   "konquest": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/konquest-26.08.1.tar.xz",
-    "hash": "sha256-/y6244O02OnECR8k1b1jC5U9x5fzwGcHyL5Ui1ULq+s="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/konquest-26.08.2.tar.xz",
+    "hash": "sha256-dN4nKxd46/eCW/JBEageS/VOFvI7nNIykUTb2MPz2RQ="
   },
   "konsole": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/konsole-26.08.1.tar.xz",
-    "hash": "sha256-ZNiqunQfRBLt4m/7u+OCRSPpQbcl0wRuwn9RD9QtguY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/konsole-26.08.2.tar.xz",
+    "hash": "sha256-IVSgOpUsKb5DXe//1MiPnS7/RKVc36M7Fqj8e/2Xghc="
   },
   "kontact": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kontact-26.08.1.tar.xz",
-    "hash": "sha256-W+CG0eR3k/eLvmB/2enBcSEtuGSbuS2UY91zmADoZCQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kontact-26.08.2.tar.xz",
+    "hash": "sha256-PSYDLa1fB3OcXCTGK6VqWUik4lhA3ysB94Hq9lAAxfw="
   },
   "kontactinterface": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kontactinterface-26.08.1.tar.xz",
-    "hash": "sha256-wzDTxvUx7BPNDdLykcoSp4fLw1zEyaFyLk0RfUVuuCE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kontactinterface-26.08.2.tar.xz",
+    "hash": "sha256-wxip6u+d+PPjvOUV9DecUoQlX3sstCSVCufMX/+Z7KM="
   },
   "kontrast": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kontrast-26.08.1.tar.xz",
-    "hash": "sha256-GiLxSD53SNiUEkLyR1UgnP2wd7Jv8odJKyBLG8pATM8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kontrast-26.08.2.tar.xz",
+    "hash": "sha256-nLc5Y39KpXrFCsD3/TcZNf4KfqHTJLnntY/7rCBErUg="
   },
   "konversation": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/konversation-26.08.1.tar.xz",
-    "hash": "sha256-DuCSaGjzEjefWlHp+BiX8aixItASB3Mzk7OASo+e+IY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/konversation-26.08.2.tar.xz",
+    "hash": "sha256-CzKuNS0YauZqYZtYwM+ARqmYdytnmuDpy4JIKS7nzZI="
   },
   "kopeninghours": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kopeninghours-26.08.1.tar.xz",
-    "hash": "sha256-8Sc2+IuEDFtkTeEwxu4udaavaKzper/eaYtc2IY57ho="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kopeninghours-26.08.2.tar.xz",
+    "hash": "sha256-F/ZxBiX1igabIP9t42Iyq/tMTM3ZDZP3ObX7ahFyaxQ="
   },
   "korganizer": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/korganizer-26.08.1.tar.xz",
-    "hash": "sha256-VYnhXRVIMczb4K7TjqBK1cVWnjTXEDjw7/3r8nCQjS8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/korganizer-26.08.2.tar.xz",
+    "hash": "sha256-4Lc25FKgID4mUlWh5GwnUm/iPYXoqouLYsQM15sh3M4="
   },
   "kosmindoormap": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kosmindoormap-26.08.1.tar.xz",
-    "hash": "sha256-kejidnQJ4hkjFn3upZj0XN1lUg9U96GMnm5te5f6YLg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kosmindoormap-26.08.2.tar.xz",
+    "hash": "sha256-IpAgSWuE+Jm1eZPpnJwvdQmJvLb75wlhC3gTsB8DjB4="
   },
   "kpat": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kpat-26.08.1.tar.xz",
-    "hash": "sha256-gyJA4XkQaCeVqybHiTkPTPqjnGx2hSPMPafCBaCjqW8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kpat-26.08.2.tar.xz",
+    "hash": "sha256-b0tp695WAtgI/oV+mJVoJVviw6m482yK2qlZ/lKbGhc="
   },
   "kpimtextedit": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kpimtextedit-26.08.1.tar.xz",
-    "hash": "sha256-6M0b3NWK9sfqye3l7ADGNXZunTLDki52YCjLDCbrcWM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kpimtextedit-26.08.2.tar.xz",
+    "hash": "sha256-gHg3sxKrRqvI+UrBjn9psdpCuLPkN+5aYoWSwwIxiNQ="
   },
   "kpkpass": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kpkpass-26.08.1.tar.xz",
-    "hash": "sha256-0bn1LiZte+IegYeAoaRXjD2M9XSSX1wCZeWD+CQIyQM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kpkpass-26.08.2.tar.xz",
+    "hash": "sha256-HiaeKhUX+RzNB3bcE3/s6BufG8I+3IzO2QKLE4qVzB4="
   },
   "kpmcore": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kpmcore-26.08.1.tar.xz",
-    "hash": "sha256-IsrFtkMsStYGrvcr+ISYPZy31SRcQ+de3RxaNvkFhmg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kpmcore-26.08.2.tar.xz",
+    "hash": "sha256-fi/zHFlAT+4DA2DBa+h3BuPpTDMi0XTDOjL7SbE9XVk="
   },
   "kpublictransport": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kpublictransport-26.08.1.tar.xz",
-    "hash": "sha256-tBAYVuik8RmK+GXPC/gDvFY36z+BQ4UJ3XAYjEegMIY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kpublictransport-26.08.2.tar.xz",
+    "hash": "sha256-kpsOEklIkrTjBmkZAG4Nj0fTYREeQr3gUC37Y46T/mA="
   },
   "kqtquickcharts": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kqtquickcharts-26.08.1.tar.xz",
-    "hash": "sha256-x2j0HmLXHX/+hADP1ImGvjpuvfauxkNkZVq9EiIQo5o="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kqtquickcharts-26.08.2.tar.xz",
+    "hash": "sha256-kN6yX9HB31zDb2qo68OTF0ISWAw/1NHCzEfWGXwwgVE="
   },
   "krdc": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/krdc-26.08.1.tar.xz",
-    "hash": "sha256-KRzl8F/E5n7WWe7JqoyfHwa/GxOlGAN15o0kAjQaDtA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/krdc-26.08.2.tar.xz",
+    "hash": "sha256-hi03Xz4fZ3q2LtOzee4v9ukMJf1NBL5ri2ZYw1qNwZY="
   },
   "krecorder": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/krecorder-26.08.1.tar.xz",
-    "hash": "sha256-u/HhR+n4nSIkBO2ivjrRRsoO18dBWgP5YYPITbKOpLQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/krecorder-26.08.2.tar.xz",
+    "hash": "sha256-Nr0e4tbNJ7ZeUP4M0p2KHKe8fQbhhqdiXGS20kqLL3k="
   },
   "kreversi": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kreversi-26.08.1.tar.xz",
-    "hash": "sha256-JRgQEV4iQnXiwr0W/CHy2S56KLnG2WjRa8k+7tIwX8o="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kreversi-26.08.2.tar.xz",
+    "hash": "sha256-3GL1Ah/5343s5maJEBrz0amxTfoEV28hvFAhdv//RbE="
   },
   "krfb": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/krfb-26.08.1.tar.xz",
-    "hash": "sha256-T4St4tA6BFL6n5VTuVEBwkuGt+68LoHT8dX+qQTdQd0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/krfb-26.08.2.tar.xz",
+    "hash": "sha256-2WVfttiMG2yvVF3aejO39yK1v880N7Y8wOrxBAyFc+4="
   },
   "kruler": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kruler-26.08.1.tar.xz",
-    "hash": "sha256-qRPZk+LPKx3qonsmumgBorILz5Iys/9S39Lxfk/aqik="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kruler-26.08.2.tar.xz",
+    "hash": "sha256-5aVUTaBDsGf+7/OGiQy5wKUpJidJNVncfGSdyU4gH2c="
   },
   "ksanecore": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ksanecore-26.08.1.tar.xz",
-    "hash": "sha256-BVXEEJthMqd0zkCBwS2d7u2P2xUvplcU9/c8sgllSU0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ksanecore-26.08.2.tar.xz",
+    "hash": "sha256-Uytp7xftKceHsNpAUBF/s/q2SZJC0j+SB+XViUyqq5o="
   },
   "kshisen": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kshisen-26.08.1.tar.xz",
-    "hash": "sha256-2hKMQG1mHVNmBZfT6D+tgoBby/yCG5HeoigpeP14dwM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kshisen-26.08.2.tar.xz",
+    "hash": "sha256-0HMnsau3BOElaj9X00RXocJGdFGG3t/MO7fZpjWnesk="
   },
   "ksirk": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ksirk-26.08.1.tar.xz",
-    "hash": "sha256-H3pB956hWMi2qjzIGO4ZToV64PfBrOhW55rLAc06JL0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ksirk-26.08.2.tar.xz",
+    "hash": "sha256-Hys/2QMQlHSLaDDjhPr8amergd8P+1Wrlw8FYhUS5uM="
   },
   "ksmtp": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ksmtp-26.08.1.tar.xz",
-    "hash": "sha256-InwFeN73lhKkyul0VEXl3/AjRY//+r8wXgbZUySPcqA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ksmtp-26.08.2.tar.xz",
+    "hash": "sha256-jZSIFbvNf09cPxnjFlESTjZ3HfGcK9EM1odjAj0kseU="
   },
   "ksnakeduel": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ksnakeduel-26.08.1.tar.xz",
-    "hash": "sha256-P5igL+IoyzXl/ZBOwnzHJkvLqBngXULpMsYZ2SjUTFk="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ksnakeduel-26.08.2.tar.xz",
+    "hash": "sha256-ZWuHlreY9z136ECX/aqPFXLzbI4u9X0LTXQ+ss8Ogu4="
   },
   "kspaceduel": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kspaceduel-26.08.1.tar.xz",
-    "hash": "sha256-Qvez2zp03PGO9BcLzse3VPJiaPVXUlfU6NJ0ZW9CYho="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kspaceduel-26.08.2.tar.xz",
+    "hash": "sha256-kNzSqqNLxm/zUP+VjWCkA058pzWbyD7elj7fRypBAN4="
   },
   "ksquares": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ksquares-26.08.1.tar.xz",
-    "hash": "sha256-x3vzLvAuaWtMPKZJBWU/cDBpG+xGLoDbXbD9fVPwXgA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ksquares-26.08.2.tar.xz",
+    "hash": "sha256-zJvThPAiW4wvu6IbO50Z2KoDJE28pmuRtmlYZXD9Pl8="
   },
   "ksudoku": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ksudoku-26.08.1.tar.xz",
-    "hash": "sha256-FjVABJeXtDOKSmsRresHc8hmJBa7klyHDYZMJWaP3J4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ksudoku-26.08.2.tar.xz",
+    "hash": "sha256-LCc3R97HGMOnoJ5Z82GcPDMwQ4qbgo3o0mEIIGE72mY="
   },
   "ksystemlog": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ksystemlog-26.08.1.tar.xz",
-    "hash": "sha256-9zB1R766/0cDAjp0fpvETfkduRnuHRe6kw30Lx6hMjE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ksystemlog-26.08.2.tar.xz",
+    "hash": "sha256-Fl9rJuXLqrE/hbfT3EoNNNhAAY/S4B7W8Xqjiri4QGs="
   },
   "kteatime": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kteatime-26.08.1.tar.xz",
-    "hash": "sha256-SwR9PEaCsFoSuOk/jsJQa1kR4x2BLTB1XsJMOnsbJXI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kteatime-26.08.2.tar.xz",
+    "hash": "sha256-YQ7RGLOnQxP7EsSmOVALzBU8I5+/p7v1ZOd2cNJnAfg="
   },
   "ktimer": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ktimer-26.08.1.tar.xz",
-    "hash": "sha256-OKm7H7smnIO1QapukRi8/3sJk9tGvQyhvnbrtIdOkwk="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ktimer-26.08.2.tar.xz",
+    "hash": "sha256-PKMJyjm1O0GrGNQENGubrLm5nkuG75opWPNm8OsAMHY="
   },
   "ktnef": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ktnef-26.08.1.tar.xz",
-    "hash": "sha256-8ESDNAOsbZNSKHzK7TWvTuoHqVudid+3QLAQYeWvSKE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ktnef-26.08.2.tar.xz",
+    "hash": "sha256-B5UHEv7gtJZUBc4EmOZlBa35yFD9KnRjERw4pHSGatg="
   },
   "ktorrent": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ktorrent-26.08.1.tar.xz",
-    "hash": "sha256-8b3nexeSFwE/C68QIKUgLg2L7fwzJYfZhm32mcrHues="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ktorrent-26.08.2.tar.xz",
+    "hash": "sha256-W4U4jIeuYXPPh0TOQ6NLHQTz4MIeCvQT8nDJJ946Gfs="
   },
   "ktouch": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ktouch-26.08.1.tar.xz",
-    "hash": "sha256-Ji2TdNvypEB9t694D3NOjZH8IAVCSiSvbbGi3YuKBfc="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ktouch-26.08.2.tar.xz",
+    "hash": "sha256-2aMJqsPt+7oDO3LACYGyi9g9M3GlwpO7P+gXRM+v1Ac="
   },
   "ktrip": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ktrip-26.08.1.tar.xz",
-    "hash": "sha256-Uvw8hJ4XwKVXQyzJnEp6OP5SOi7j9Rof3JvYaswOkyo="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ktrip-26.08.2.tar.xz",
+    "hash": "sha256-Vjr+gz6IJsLsBKMGfLsw1FEoE5k+TweaRyJflM6pmwA="
   },
   "ktuberling": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/ktuberling-26.08.1.tar.xz",
-    "hash": "sha256-v3e2QjZdWMjERKe5xq6svNL6sR4IlbZZpaQ05nG1UXg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/ktuberling-26.08.2.tar.xz",
+    "hash": "sha256-1bRef4YdnCKyWHdgOsJp5jAjfinwp3J4lK9WpHxBcG4="
   },
   "kturtle": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kturtle-26.08.1.tar.xz",
-    "hash": "sha256-B74l+HVFId2w0UUQEzzA6CInt6PWWavcBbImgSHfXhw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kturtle-26.08.2.tar.xz",
+    "hash": "sha256-lES11Zr9+yHeAnH+uFh5Smjo1500W9elvbtwodJWaio="
   },
   "kubrick": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kubrick-26.08.1.tar.xz",
-    "hash": "sha256-gIAmS0Voo9SAhO+0toC9/mgND0yG4kK5dU5ZWLgP0Kg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kubrick-26.08.2.tar.xz",
+    "hash": "sha256-OGzLXMP4seZySCRDGJN3/x+HKVWKIvhG5jiCY3ZYTmI="
   },
   "kunifiedpush": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kunifiedpush-26.08.1.tar.xz",
-    "hash": "sha256-gYR2+/h9+QP5L4dTAquddvwTbQX0JTDTX1jzzBDwqQQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kunifiedpush-26.08.2.tar.xz",
+    "hash": "sha256-UtnHolVYkINLTqdzsJaOJ0i8yrq92MBtB2uo5iis0Cs="
   },
   "kwalletmanager": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kwalletmanager-26.08.1.tar.xz",
-    "hash": "sha256-nHR2pHmIQnjr6AJIB78lxnCcWi2oqrpa7PJM3RHuch8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kwalletmanager-26.08.2.tar.xz",
+    "hash": "sha256-V5z5DJ1umqn/EDdHIIxmoXLvzzM4pfDXOE5jx54Xtmo="
   },
   "kwave": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kwave-26.08.1.tar.xz",
-    "hash": "sha256-f2SsaiOo49dgBFHwXmEOfQKCIKHwrty9z34knDurPxU="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kwave-26.08.2.tar.xz",
+    "hash": "sha256-1P9jMwPocODpxZ63rfxLL1rYK2z7NKSzbeZUjHCEWng="
   },
   "kweather": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kweather-26.08.1.tar.xz",
-    "hash": "sha256-IbYcpKKfScKrcXYkYF6dvgq9gFSqwv0mCYSS8pyHHPo="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kweather-26.08.2.tar.xz",
+    "hash": "sha256-tmbI9Pi8ZmlRLsJE8Rm/2yJWM4WV8s0sWAlcmiNJvfE="
   },
   "kweathercore": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kweathercore-26.08.1.tar.xz",
-    "hash": "sha256-6JvK0DY0f3azm/TYO2irN9kD4TzeJDR+PXJLDlCep/0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kweathercore-26.08.2.tar.xz",
+    "hash": "sha256-qKWtirjBDz6DUqqm4L33RqSJt48+vtflPk1C1SCZSWE="
   },
   "kwordquiz": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/kwordquiz-26.08.1.tar.xz",
-    "hash": "sha256-WYVFn0GnO6taZR/ka7l8DJ4jorxDOx7/aGcTgxriSs0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/kwordquiz-26.08.2.tar.xz",
+    "hash": "sha256-ralgw0dPfJCd4E0gYFzJcOmsMX4AohWgY0mOT7I80Ig="
   },
   "libgravatar": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libgravatar-26.08.1.tar.xz",
-    "hash": "sha256-RZ4kXbCHLuX3gNTMkICOkNn8tj8O6cIlUsFdYHVMOI8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libgravatar-26.08.2.tar.xz",
+    "hash": "sha256-vXHsb+/ZhAJoPdAER+DKuMKfH2kHhEYtv6qx7JUjQGk="
   },
   "libkcddb": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libkcddb-26.08.1.tar.xz",
-    "hash": "sha256-LYa9Wf+NHVR05ZTKCozi71ocq/mifzV8boPJkg3R2vs="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libkcddb-26.08.2.tar.xz",
+    "hash": "sha256-zxWUrcokRK74+t/BwZu56APK5fQ95EpGhx/Gz0gSHiE="
   },
   "libkdcraw": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libkdcraw-26.08.1.tar.xz",
-    "hash": "sha256-z0lHkEOnVVf4KwITAZxFKR1hImfkVLZtk58EsYnE8YI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libkdcraw-26.08.2.tar.xz",
+    "hash": "sha256-Hk78xBbYwqP1wePB1FiTjKJDl1/NoJS5EBmZF19QWVk="
   },
   "libkdegames": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libkdegames-26.08.1.tar.xz",
-    "hash": "sha256-VkT7D/yQdEZf2g1TPlz1zWYxl/3fr6PnSUaO66WGQMs="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libkdegames-26.08.2.tar.xz",
+    "hash": "sha256-ZPXBoMeYMwV/8j+iRqk4c61lcwyCXCukYpZ0G8B5064="
   },
   "libkdepim": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libkdepim-26.08.1.tar.xz",
-    "hash": "sha256-9N6ZCrmo44ufc4cMH5Uj1Rxp7edbjM8tYuUb5IqGFoI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libkdepim-26.08.2.tar.xz",
+    "hash": "sha256-SiTAbXL7H5WphRn2aEfSzwacLhXNr+ryMhBR1W0Y3dU="
   },
   "libkeduvocdocument": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libkeduvocdocument-26.08.1.tar.xz",
-    "hash": "sha256-KSi2KvIdCN4vT/1e/gVeAHsyG/LGdQRbbe+2eZCXiY4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libkeduvocdocument-26.08.2.tar.xz",
+    "hash": "sha256-/JSMgE7MqxnUGK+v0lSd2ZoOwt3KyntxAl/Dujt3NJU="
   },
   "libkexiv2": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libkexiv2-26.08.1.tar.xz",
-    "hash": "sha256-1QzD5kHR2d1qDy6lzY4OIQ5zhvEbonKbCt4nhUALDjE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libkexiv2-26.08.2.tar.xz",
+    "hash": "sha256-oEkjNzdK4Z2fpzpgVFG6EFNs+/UxCK9+m/d97757zQA="
   },
   "libkgapi": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libkgapi-26.08.1.tar.xz",
-    "hash": "sha256-Q13Xsg0FR9RWJ6Rx4S2WlRGdwET3cARsszAXdXrzdd4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libkgapi-26.08.2.tar.xz",
+    "hash": "sha256-CRs7bjf4zPX8vi3TVNsFlY9IiJ+HVo+tJIFauFNU/iU="
   },
   "libkleo": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libkleo-26.08.1.tar.xz",
-    "hash": "sha256-V4aPL4nsMHQj1JhqoYE4C+WL6jEeRfwpphf38KMuTuw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libkleo-26.08.2.tar.xz",
+    "hash": "sha256-cNzlL61i0yoxIlQr+076IM0eDj3pInO8uq5wTzLtPzI="
   },
   "libkmahjongg": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libkmahjongg-26.08.1.tar.xz",
-    "hash": "sha256-EdaKnLvas6AzGmtqNTtSLL3EWsTawj7HoIBVlfngG6w="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libkmahjongg-26.08.2.tar.xz",
+    "hash": "sha256-X1tZLlSjogKTB6MIDqmMna1D+e5Fo1ba9klllw6rkfE="
   },
   "libkomparediff2": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libkomparediff2-26.08.1.tar.xz",
-    "hash": "sha256-0iKQGwqQ+FPyHoa/CNtzw+22Xo1Lv4IGJlEt+CyEMMI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libkomparediff2-26.08.2.tar.xz",
+    "hash": "sha256-/9wpOmkEpidANXFoqJt6YclVVXzdu2lZgBWUDRnTaNs="
   },
   "libksane": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libksane-26.08.1.tar.xz",
-    "hash": "sha256-lSge/ZqHVNFSiJlYM23rnhYpHvdygLsp+NSOntkm/Ac="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libksane-26.08.2.tar.xz",
+    "hash": "sha256-3ZkLl3o1dfVzBPZBP1ndn2erICgozzED3LUDXv4+cDU="
   },
   "libksieve": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libksieve-26.08.1.tar.xz",
-    "hash": "sha256-bpYpxKrjAfss/Y1cODxke7M6BNDpg9zU+uiWTVrWftY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libksieve-26.08.2.tar.xz",
+    "hash": "sha256-JN0zjHIVzCAx3wEe26gYob+xWBifcfF+bkKGU0txbFQ="
   },
   "libktorrent": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/libktorrent-26.08.1.tar.xz",
-    "hash": "sha256-ClXRKQJPObR0zrEIv6U2ysoV/qbLD7Oqe7C4esxHaEU="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/libktorrent-26.08.2.tar.xz",
+    "hash": "sha256-FAqOkLKw0vka0SqdD/loes6sRO3gwG4A1/QcqZk0C14="
   },
   "lokalize": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/lokalize-26.08.1.tar.xz",
-    "hash": "sha256-CFUmEg+81zNaSDc+9jBWEqXopBwGNxDygqvj+Q2nQX4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/lokalize-26.08.2.tar.xz",
+    "hash": "sha256-98c8d6FYzy3zOafMBA6a3ZmagzHwwrKm26LivhDq7/0="
   },
   "lskat": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/lskat-26.08.1.tar.xz",
-    "hash": "sha256-dc8cfl5A6CE/YpiJvSmvH1bEQmBxGRhGZ3cUansE5bo="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/lskat-26.08.2.tar.xz",
+    "hash": "sha256-FXEB5p1ME1YSlBm0u4ICWNsrd+7tuL62PXn1vTWlpz4="
   },
   "mailcommon": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/mailcommon-26.08.1.tar.xz",
-    "hash": "sha256-BVu64ODfnwYQ/KKkMD/myqvfwgaRCgSDLL1xezwTdOQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/mailcommon-26.08.2.tar.xz",
+    "hash": "sha256-pposfGE60TeMi8MeidxTlBAVNNtk2dg9mvpvOrhbOdg="
   },
   "mailimporter": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/mailimporter-26.08.1.tar.xz",
-    "hash": "sha256-4xgbs1AqVDO+Qa+CregBKuUPlwykwgkgaLCrOZt1d1I="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/mailimporter-26.08.2.tar.xz",
+    "hash": "sha256-e63x4j+KNmDyDZ42OXvGAV3HDAulGCX9b0ftQFpVhTw="
   },
   "marble": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/marble-26.08.1.tar.xz",
-    "hash": "sha256-qNX7+2uMxKhRffbnUUOvza6815lfiPekWdaxfJuuGpg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/marble-26.08.2.tar.xz",
+    "hash": "sha256-4zbk3UVhJwCkkkIK6ejUakhH38QUL84Z+JEm2XlIMGQ="
   },
   "markdownpart": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/markdownpart-26.08.1.tar.xz",
-    "hash": "sha256-LD/1ZP540NroCuRYdczLGv6NpWBFuaDCxH0TsppaaCc="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/markdownpart-26.08.2.tar.xz",
+    "hash": "sha256-d4b6ZwebI93ts5Zg4G0STyvM+P6EhsOG2A6tG81BGMI="
   },
   "massif-visualizer": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/massif-visualizer-26.08.1.tar.xz",
-    "hash": "sha256-Knm3sI7eoQ/RI2htnVk0qGoCD1RliaQxYHxhxleuYoQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/massif-visualizer-26.08.2.tar.xz",
+    "hash": "sha256-wFwPq2OdckQ+b4n53dUrVcMroOgwkQ0WLRyVwLbyC4Y="
   },
   "mbox-importer": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/mbox-importer-26.08.1.tar.xz",
-    "hash": "sha256-SJ3TlNR4k/4mnf0btmQPN2RcHgf5fqDYtBx/4Eu/gSQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/mbox-importer-26.08.2.tar.xz",
+    "hash": "sha256-SO97kKfONf4iU9Ji0X59dPeDkbxWYEi/UhRQ5JH4tl0="
   },
   "merkuro": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/merkuro-26.08.1.tar.xz",
-    "hash": "sha256-A231K+UsH8eyOa2kS9Ret/h1wT9ZtQCecCnTA7FSoW4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/merkuro-26.08.2.tar.xz",
+    "hash": "sha256-ygNttQoOPaqslr6eHaSPHo1zzl37lCvLrt83hctmqR8="
   },
   "messagelib": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/messagelib-26.08.1.tar.xz",
-    "hash": "sha256-Dz1bcqTEm+6IqkxDKxJ/heHxUur+zW1b1qvKXAUgbWg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/messagelib-26.08.2.tar.xz",
+    "hash": "sha256-emAD0CcEKtn2mhb4TLATLLijBsKKwPpwCHtQXczKbjs="
   },
   "mimetreeparser": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/mimetreeparser-26.08.1.tar.xz",
-    "hash": "sha256-uBUGpYdgOcCqmWn3vXEECICxcbUwFKdqi7rtAih8xfk="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/mimetreeparser-26.08.2.tar.xz",
+    "hash": "sha256-grTjfLWbcmTvE7bowYvn1ZZm9Mv7UbWuDx16tuo1zQk="
   },
   "minuet": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/minuet-26.08.1.tar.xz",
-    "hash": "sha256-fR/FzQXKGdrNR654lleOf1r4LieAG2tGfPmSPPsPxxk="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/minuet-26.08.2.tar.xz",
+    "hash": "sha256-AeE8Q6v7vwrmYrDS7EqbVhjz+4uK4d7Girvr7Be9/NQ="
   },
   "neochat": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/neochat-26.08.1.tar.xz",
-    "hash": "sha256-10WozYeMidm9MiftAnMykzvLm1QVsdVf8ph8BYf9gYI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/neochat-26.08.2.tar.xz",
+    "hash": "sha256-0syGHwC5da3kgTyfQ0Cj01/yTZvKudc392iN0TNyfQ0="
   },
   "okular": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/okular-26.08.1.tar.xz",
-    "hash": "sha256-frJsN+5CtmV1Jq7d0bznHFVW44ZXcqZ39Jto3rRohdY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/okular-26.08.2.tar.xz",
+    "hash": "sha256-+bOavLfGw6zl16z2afp+1HzzqnuTKotqviq72AdfyfU="
   },
   "palapeli": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/palapeli-26.08.1.tar.xz",
-    "hash": "sha256-fRF5YtsjDjD62foA42BPo1IBDS0FD+hQtttL0gxlGCU="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/palapeli-26.08.2.tar.xz",
+    "hash": "sha256-3ZIn8ZTY9xE/+72FfoXhINZUZ/mPobOSi4SFWg4zUpU="
   },
   "parley": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/parley-26.08.1.tar.xz",
-    "hash": "sha256-91rW2o2bhn7STXJ1MzkCJpmD0JTQajKXHWySnNZSMwY="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/parley-26.08.2.tar.xz",
+    "hash": "sha256-5g8C5tJT4B707Hc/NbonJRl14A0g29lemAmh0B/oQW4="
   },
   "partitionmanager": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/partitionmanager-26.08.1.tar.xz",
-    "hash": "sha256-rL21djjXX0e28H1urRKvNw0/U4hY10UjpnNUjOx3ERA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/partitionmanager-26.08.2.tar.xz",
+    "hash": "sha256-GfLjj3mCuLWm2+fjCIxw+I4fnKCJrEsJthW3DUpMcpI="
   },
   "picmi": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/picmi-26.08.1.tar.xz",
-    "hash": "sha256-wgCo6OyqKGvCwFfzeoP2OVOknJ4LvLJ6255IL8JFzKQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/picmi-26.08.2.tar.xz",
+    "hash": "sha256-HQZcrK/ZEFriSUHiW+B7vUspQU5aIyHccSkfKV/AMjE="
   },
   "pim-data-exporter": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/pim-data-exporter-26.08.1.tar.xz",
-    "hash": "sha256-WXuaXEv11kPZ2pZ7pYdwqvakLsteCNwRhgoc83OE1lE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/pim-data-exporter-26.08.2.tar.xz",
+    "hash": "sha256-1MfZlm5TzHMY0xz8tEfyK8Q/3UGG7wwrZiKaS56p5Lw="
   },
   "pim-sieve-editor": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/pim-sieve-editor-26.08.1.tar.xz",
-    "hash": "sha256-lBXUdOX8Lc1oF79ayX9i5BbKYGr5l2LHh21K3T1znlw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/pim-sieve-editor-26.08.2.tar.xz",
+    "hash": "sha256-9/JNTASW7kVlq8aCGjs1P31rfVmU8keCBCckPsr9VRw="
   },
   "pimcommon": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/pimcommon-26.08.1.tar.xz",
-    "hash": "sha256-Z+oJdsij03wiTg8qXbCNy4g0Lwx3N48ot6729QL8y34="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/pimcommon-26.08.2.tar.xz",
+    "hash": "sha256-uTln4NGYiTtfz4qQ52rmPEZdhhPuG0UprJQlIWw28V4="
   },
   "plasma-camera": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/plasma-camera-26.08.1.tar.xz",
-    "hash": "sha256-t3qr20RNZoIDdvTcgedLjki1xO0JZi+kyXF2erQXYio="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/plasma-camera-26.08.2.tar.xz",
+    "hash": "sha256-dz7r2zoJu5pXUOLF+NvdXogpij7fRY9K4qxBOJnkZUk="
   },
   "plasma-phonebook": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/plasma-phonebook-26.08.1.tar.xz",
-    "hash": "sha256-1LFniNhqzefKCvwTVntzeuzIM6wzUrFUKrRU/odpR9I="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/plasma-phonebook-26.08.2.tar.xz",
+    "hash": "sha256-hxdZUab4WowmlIE9lW4KrhuaBJQ/jmZ74b3YQ5IpLNU="
   },
   "plasma-settings": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/plasma-settings-26.08.1.tar.xz",
-    "hash": "sha256-twSffqTC/WnPhjLPJ22dHATS0wqPziR8fT+yz9Zqw3Q="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/plasma-settings-26.08.2.tar.xz",
+    "hash": "sha256-kvY1avXAbPdaPHIm3xqa2ApFbN4OxWHkfG7kUUaYgHU="
   },
   "plasmatube": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/plasmatube-26.08.1.tar.xz",
-    "hash": "sha256-2sNvUz4jZmP7OUeKGojCKXOlng5Kg435faBj8OyBThI="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/plasmatube-26.08.2.tar.xz",
+    "hash": "sha256-HJUIkrCQmAQP0D1g0ToCmUfWR9Zi00ib/e5vLvML8W4="
   },
   "poxml": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/poxml-26.08.1.tar.xz",
-    "hash": "sha256-dfJ/wwMw+T3oO4T+K8m8hgCnTMyKx5z9Ay1oHKZR1YU="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/poxml-26.08.2.tar.xz",
+    "hash": "sha256-dGKLtQyRazTD26UGHpTPTTe8GjcsVzg5VcHlz3LSLsE="
   },
   "qmlkonsole": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/qmlkonsole-26.08.1.tar.xz",
-    "hash": "sha256-OVtoRfVS97WPi8w5sQ86F3N5HayIg0+1/WqiYcN7EZw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/qmlkonsole-26.08.2.tar.xz",
+    "hash": "sha256-2jSpIaqjADXwQ13Lv36gG8TpmJvjG2jZUYwHZ2wni7Q="
   },
   "qrca": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/qrca-26.08.1.tar.xz",
-    "hash": "sha256-y7B1jvz6EskGzz2dLLQWFPwoF6foN9BwYWHJsLZCzI4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/qrca-26.08.2.tar.xz",
+    "hash": "sha256-UXsGf6J4GzrEN16CgylwbIJ3Bx5Z9weWAn8V3mhOOvM="
   },
   "rocs": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/rocs-26.08.1.tar.xz",
-    "hash": "sha256-og+zoQBSMYHiP/feNAL590M5y+7INn3Ssk3BJfVVWDQ="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/rocs-26.08.2.tar.xz",
+    "hash": "sha256-Dx+eZBuH0Mhy1uFidvR+qfRra3ZEqIhIJR8mA7bv04Y="
   },
   "signon-kwallet-extension": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/signon-kwallet-extension-26.08.1.tar.xz",
-    "hash": "sha256-1Q9CtyXl0by3yePK/3fCucg1cVVnQn5UTDgk5IR3bO0="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/signon-kwallet-extension-26.08.2.tar.xz",
+    "hash": "sha256-vFzSzHloPO4l5/itW0BeAElM/ryX9UPD4RhbjK8diPE="
   },
   "skanlite": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/skanlite-26.08.1.tar.xz",
-    "hash": "sha256-erg/9cPVv+XjU0p3pUI96IoOpDhQpqVmZVHy5oTYe7I="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/skanlite-26.08.2.tar.xz",
+    "hash": "sha256-V3iYNam8SI5+iyBOd6Y2z1MWZZIpQn41dlTIXCId9cI="
   },
   "skanpage": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/skanpage-26.08.1.tar.xz",
-    "hash": "sha256-hJM4KCMRyaLJNvOq6POL6LfueokFkpEkUutEJOWoKwE="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/skanpage-26.08.2.tar.xz",
+    "hash": "sha256-HgbIQu53TeIaAncsW7ZGCIxt6XCvIumz6HknO2Fb/m4="
   },
   "skladnik": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/skladnik-26.08.1.tar.xz",
-    "hash": "sha256-qza20Uk0r1X/Eq8fxAZuogAANEDblJBg4DQb65jItfM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/skladnik-26.08.2.tar.xz",
+    "hash": "sha256-K09b1+pODNeONyhe7CN5MNzm9kZpLb4nO5o3q2NWFK0="
   },
   "step": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/step-26.08.1.tar.xz",
-    "hash": "sha256-ki9Ig7q/UvMNCLYY4EWhGFJjWGkLQou2uqhWJANUYtA="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/step-26.08.2.tar.xz",
+    "hash": "sha256-C7k3+i1fNPYYXwGR/i1W3XR1H2L5hGFD4z254wZSRwk="
   },
   "svgpart": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/svgpart-26.08.1.tar.xz",
-    "hash": "sha256-RSO0OaduwGvOQwnd/Bd3afDWfEO2a0xPf2EdfW6cdGg="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/svgpart-26.08.2.tar.xz",
+    "hash": "sha256-n2p6TZPnAhAs+cMD/t3IflTe7vZkK+Fl7H+xaBnbMho="
   },
   "sweeper": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/sweeper-26.08.1.tar.xz",
-    "hash": "sha256-StZJUEkno1nu0K6s/4XXSslYV3z3hoWmWdaaSJDfBgM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/sweeper-26.08.2.tar.xz",
+    "hash": "sha256-+cFezf8UELc/A6XzhEMXLvPXbGhHfJ4eEd9fYfgXq+w="
   },
   "telly-skout": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/telly-skout-26.08.1.tar.xz",
-    "hash": "sha256-gR5quz1I6R50AkruIAOnYeCSeQC1IZuqrocsj9EMVp8="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/telly-skout-26.08.2.tar.xz",
+    "hash": "sha256-l5fxPXqbs3tveWlelKdX0DiVozK7kRuFq7ENO221uw0="
   },
   "tokodon": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/tokodon-26.08.1.tar.xz",
-    "hash": "sha256-Gsbh26BIkw9x+hUnlrilgNG5Dgr3VFQtyr1b1zHkxmw="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/tokodon-26.08.2.tar.xz",
+    "hash": "sha256-KNjjkv2Tx6j+WYIsB4lLScp2+9AEcfPKbOWYTRLb+yU="
   },
   "umbrello": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/umbrello-26.08.1.tar.xz",
-    "hash": "sha256-JcwoL5y6RfS4PWx7HofvmXTATNJpyGQ6Ay2w9tSGg4s="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/umbrello-26.08.2.tar.xz",
+    "hash": "sha256-PsHn578Wf95RMTpwljXNlG/Sf7YufTJV8YRMdq+qCs8="
   },
   "yakuake": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/yakuake-26.08.1.tar.xz",
-    "hash": "sha256-cjqAZoH66z1KovvJPhE5L2+7Zti/rcxVCMNV0uqok+4="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/yakuake-26.08.2.tar.xz",
+    "hash": "sha256-fwzoYhjtE8Q+DNVEwRWDqXAJlZU8voZC2qPg1nWFujY="
   },
   "zanshin": {
-    "version": "26.08.1",
-    "url": "mirror://kde/stable/release-service/26.08.1/src/zanshin-26.08.1.tar.xz",
-    "hash": "sha256-69TVKOsmbTx/7CeBNL54THhcsc5R8f2vQ727wg5TxiM="
+    "version": "26.08.2",
+    "url": "mirror://kde/stable/release-service/26.08.2/src/zanshin-26.08.2.tar.xz",
+    "hash": "sha256-UUV+BdDkXemP/rub0fnHTEt+0p7pkXko3V0d3atnJEw="
   }
 }
\ No newline at end of file
