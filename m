From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamcontroller: drop
Date: Sat, 20 Sep 2025 17:39:37 +0000
Message-ID: <444713.patch.4eba7aebe063@nixpkgs.nixlore.dev>
In-Reply-To: <444713@nixpkgs.nixlore.dev>
References: <444713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444713/commits/4eba7aebe063d7f48fa573ceb40e7d2a8208324c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md        |  2 +
 pkgs/by-name/st/steamcontroller/package.nix | 43 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 3 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/st/steamcontroller/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 2ae1b246f392..38d5e8876153 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -119,6 +119,8 @@
 
 - `fetchtorrent`, when using the "rqbit" backend, erroneously started fetching files into a subdirectory in Nixpkgs 24.11.  The original behaviour &ndash; which matches the behaviour using the "transmission" backend &ndash; has now been restored.  Users reliant on the erroneous behaviour can temporarily maintain it by adding `flatten = false` to the `fetchtorrent` arguments; Nix will produce an evaluation warning for anyone using `backend = "rqbit"` without `flatten = true`.
 
+- `steamcontroller` has been removed due to lack of upstream maintenance. Consider using `sc-controller` instead.
+
 - `linux` and all other Linux kernel packages have moved all in-tree kernel modules into a new `modules` output.
 
 - `webfontkitgenerator` has been renamed to `webfont-bundler`, following the rename of the upstream project.
diff --git a/pkgs/by-name/st/steamcontroller/package.nix b/pkgs/by-name/st/steamcontroller/package.nix
deleted file mode 100644
index 564b04fb4171..000000000000
--- a/pkgs/by-name/st/steamcontroller/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  libusb1,
-  linuxHeaders,
-}:
-
-with python3Packages;
-
-buildPythonApplication {
-  pname = "steamcontroller";
-  version = "2017-08-11";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "ynsta";
-    repo = "steamcontroller";
-    rev = "80928ce237925e0d0d7a65a45b481435ba6b931e";
-    sha256 = "0lv9j2zv8fmkmc0x9r7fa8zac2xrwfczms35qz1nfa1hr84wniid";
-  };
-
-  postPatch = ''
-    substituteInPlace src/uinput.py --replace \
-      "/usr/include" "${linuxHeaders}/include"
-  '';
-
-  buildInputs = [ libusb1 ];
-  propagatedBuildInputs = [
-    psutil
-    python3Packages.libusb1
-  ];
-  doCheck = false;
-  pythonImportsCheck = [ "steamcontroller" ];
-
-  meta = with lib; {
-    description = "Standalone Steam controller driver";
-    homepage = "https://github.com/ynsta/steamcontroller";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rnhmjoj ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 043041e28f8f..a30a122bbfa3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2355,6 +2355,7 @@ mapAliases {
   starpls-bin = starpls; # Added 2024-10-30
   starspace = throw "starspace has been removed from nixpkgs, as it was broken"; # Added 2024-07-15
   station = throw "station has been removed from nixpkgs, as there were no committers among its maintainers to unblock security issues"; # added 2025-06-16
+  steamcontroller = throw "'steamcontroller' has been removed due to lack of upstream maintenance. Consider using 'sc-controller' instead."; # Added 2025-09-20
   steamPackages = {
     steamArch = throw "`steamPackages.steamArch` has been removed as it's no longer applicable"; # Added 2024-10-16
     steam = lib.warnOnInstantiate "`steamPackages.steam` has been moved to top level as `steam-unwrapped`" steam-unwrapped; # Added 2024-10-16
