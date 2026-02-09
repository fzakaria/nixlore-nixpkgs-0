From: "felix" <felix.hedenstrom@rocker.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intune: Bump intune to 1.2511.11
Date: Mon, 09 Feb 2026 10:44:47 +0000
Message-ID: <488693.patch.0b1561d268ff@nixpkgs.nixlore.dev>
In-Reply-To: <488693@nixpkgs.nixlore.dev>
References: <488693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488693/commits/0b1561d268ff9fa23962972541d0cda9eb1ce804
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
index bccc6d76396f..459facba8bbf 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -30,11 +30,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "intune-portal";
-  version = "1.2503.10-noble";
+  version = "1.2511.11-noble";
 
   src = fetchurl {
     url = "https://packages.microsoft.com/ubuntu/24.04/prod/pool/main/i/intune-portal/intune-portal_${version}_amd64.deb";
-    hash = "sha256-NlJ8m7V1yLErOntprHs3EagPtwSzYWd7NBH0jc72+i4=";
+    hash = "sha256-MLVrO1OXkVappLyzydxBneh1hlJ9rORO9FTNcq69p8Q=";
   };
 
   nativeBuildInputs = [ dpkg ];
