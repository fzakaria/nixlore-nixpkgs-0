From: "felix" <felix.hedenstrom@rocker.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intune: Bump intune to 1.2511.11
Date: Thu, 12 Feb 2026 12:50:17 +0000
Message-ID: <489778.patch.84f51ec7632b@nixpkgs.nixlore.dev>
In-Reply-To: <489778@nixpkgs.nixlore.dev>
References: <489778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489778/commits/84f51ec7632b80fb6d4e2ba0959497b566309132
X-GitHub-Login: felix-hedenstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/intune.nix | 5 +++++
 pkgs/by-name/in/intune-portal/package.nix  | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/intune.nix b/nixos/modules/services/security/intune.nix
index 59ae735a1a8c..12b02a206594 100644
--- a/nixos/modules/services/security/intune.nix
+++ b/nixos/modules/services/security/intune.nix
@@ -30,6 +30,11 @@ in
 
     systemd.tmpfiles.packages = [ pkgs.intune-portal ];
     services.dbus.packages = [ pkgs.microsoft-identity-broker ];
+
+    systemd.services.microsoft-identity-device-broker.wantedBy = [ "multi-user.target" ];
+    systemd.sockets.intune-daemon.wantedBy = [ "sockets.target" ];
+    systemd.user.services.microsoft-identity-broker.wantedBy = [ "default.target" ];
+    systemd.user.services.intune-agent.wantedBy = [ "default.target" ];
   };
 
   meta = {
diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index e5de6fd62eea..e7c947943170 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -29,11 +29,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "intune-portal";
-  version = "1.2511.7-noble";
+  version = "1.2511.11-noble";
 
   src = fetchurl {
     url = "https://packages.microsoft.com/ubuntu/24.04/prod/pool/main/i/intune-portal/intune-portal_${version}_amd64.deb";
-    hash = "sha256-MHvAmkemx28ZNcVloFNxJ03YbxrgVPvB7OOMYR6Oyo8=";
+    hash = "sha256-MLVrO1OXkVappLyzydxBneh1hlJ9rORO9FTNcq69p8Q=";
   };
 
   nativeBuildInputs = [ dpkg ];
