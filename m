From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telepresence: remove
Date: Fri, 22 Aug 2025 06:12:45 +0000
Message-ID: <435787.patch.039af6c57e09@nixpkgs.nixlore.dev>
In-Reply-To: <435787@nixpkgs.nixlore.dev>
References: <435787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435787/commits/039af6c57e09adb2323fadc5179036c2d2766822
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karaolidis please let me know if this is still in use or if the fix in
Jan 2025 was just zero hydra failures type build fix stuff as this looks
pretty darn EOL upstream.

I am getting rid of references to the identifier pythonPackages.
---
 doc/release-notes/rl-2511.section.md          |  2 +
 .../tools/networking/telepresence/default.nix | 64 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 4 files changed, 3 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/tools/networking/telepresence/default.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 01fa21d1f229..03bc0e3c6664 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -30,6 +30,8 @@
 
 - `mx-puppet-discord` was removed from nixpkgs along with its NixOS module as it was unmaintained and was the only user of sha1 hashes in tree.
 
+- `telepresence` was removed in favour of telepresence2.
+
 - `conduwuit` was removed due to upstream ceasing development and deleting their repository. For existing data, a migration to `matrix-conduit`, `matrix-continuwuity` or `matrix-tuwunel` may be possible.
 
 - `gnome-keyring` no longer ships with an SSH agent anymore because it has been deprecated upstream. You should use `gcr_4` instead, which provides the same features. More information on why this was done can be found on [the relevant GCR upstream PR](https://gitlab.gnome.org/GNOME/gcr/-/merge_requests/67).
diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
deleted file mode 100644
index 8ceb33ad19ea..000000000000
--- a/pkgs/tools/networking/telepresence/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchFromGitHub,
-  makeWrapper,
-  sshfs-fuse,
-  torsocks,
-  sshuttle,
-  conntrack-tools,
-  openssh,
-  coreutils,
-  iptables,
-  bash,
-}:
-
-let
-  sshuttle-telepresence = lib.overrideDerivation sshuttle (p: {
-    postInstall = "mv $out/bin/sshuttle $out/bin/sshuttle-telepresence";
-  });
-in
-pythonPackages.buildPythonPackage rec {
-  pname = "telepresence";
-  version = "0.109";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "telepresenceio";
-    repo = "telepresence";
-    rev = version;
-    sha256 = "1ccc8bzcdxp6rh6llk7grcnmyc05fq7dz5w0mifdzjv3a473hsky";
-  };
-
-  patches = [
-    ./fix-versioneer.patch
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    wrapProgram $out/bin/telepresence \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          sshfs-fuse
-          torsocks
-          conntrack-tools
-          sshuttle-telepresence
-          openssh
-          coreutils
-          iptables
-          bash
-        ]
-      }
-  '';
-
-  doCheck = false;
-
-  meta = {
-    homepage = "https://www.telepresence.io/";
-    description = "Local development against a remote Kubernetes or OpenShift cluster";
-    mainProgram = "telepresence";
-    license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ offline ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 56f14e523835..dcf5f847b0ee 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2169,6 +2169,7 @@ mapAliases {
   teleport_13 = throw "teleport 13 has been removed as it is EOL. Please upgrade to Teleport 14 or later"; # Added 2024-05-26
   teleport_14 = throw "teleport 14 has been removed as it is EOL. Please upgrade to Teleport 15 or later"; # Added 2024-10-18
   teleport_15 = throw "teleport 15 has been removed as it is EOL. Please upgrade to Teleport 16 or later"; # Added 2025-03-28
+  telepresence = throw "telepresence 1 is from 2020 and is unmaintained, consider upgrading to telepresence2."; # added 2025-08-21
   temporalite = throw "'temporalite' has been removed as it is obsolete and unmaintained, please use 'temporal-cli' instead (with `temporal server start-dev`)"; # Added 2025-06-26
   terminus-nerdfont = lib.warnOnInstantiate "terminus-nerdfont is redundant. Use nerd-fonts.terminess-ttf instead." nerd-fonts.terminess-ttf; # Added 2024-11-10
   temurin-bin-20 = throw "Temurin 20 has been removed as it has reached its end of life"; # Added 2024-08-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3072866de458..79d3060de69a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4291,10 +4291,6 @@ with pkgs;
 
   buildTeleport = callPackage ../build-support/teleport { };
 
-  telepresence = callPackage ../tools/networking/telepresence {
-    pythonPackages = python3Packages;
-  };
-
   texmacs = libsForQt5.callPackage ../applications/editors/texmacs {
     extraFonts = true;
   };
