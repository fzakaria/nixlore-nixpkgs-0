From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quorum: drop
Date: Fri, 07 Nov 2025 16:24:40 +0000
Message-ID: <459502.patch.37fecf866dcb@nixpkgs.nixlore.dev>
In-Reply-To: <459502@nixpkgs.nixlore.dev>
References: <459502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459502/commits/37fecf866dcb1770182e5126651002ea8fc8dd93
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quorum package has been broken since October 2024 [1], upstream's
most recent code change was in June 2024 [2], and the project
website [3] returns an error.

[1] https://hydra.nixos.org/build/311786489
[2] https://github.com/Consensys/quorum/commits/master/
[3] https://www.goquorum.com/
---
 pkgs/by-name/qu/quorum/package.nix | 40 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/qu/quorum/package.nix

diff --git a/pkgs/by-name/qu/quorum/package.nix b/pkgs/by-name/qu/quorum/package.nix
deleted file mode 100644
index bf90365276b1..000000000000
--- a/pkgs/by-name/qu/quorum/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "quorum";
-  version = "24.4.1";
-
-  src = fetchFromGitHub {
-    owner = "Consensys";
-    repo = "quorum";
-    rev = "v${version}";
-    hash = "sha256-pW8I4ivcKo6dsa8rQVKU6nUZuKxaki/7cMDKwEsSzNw=";
-  };
-
-  vendorHash = "sha256-YK2zpQz4pAFyA+aHOn6Nx0htl5SJ2HNC+TDV1RdLQJk=";
-
-  subPackages = [
-    "cmd/geth"
-    "cmd/bootnode"
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  passthru.tests = { inherit (nixosTests) quorum; };
-
-  meta = with lib; {
-    description = "Permissioned implementation of Ethereum supporting data privacy";
-    homepage = "https://consensys.net/quorum/";
-    license = licenses.lgpl3;
-    maintainers = with maintainers; [ mmahut ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8cf4433b21b4..53a26559f637 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1308,6 +1308,7 @@ mapAliases {
   quaternion-qt5 = throw "'quaternion-qt5' has been removed as quaternion dropped Qt5 support with v0.0.97.1"; # Added 2025-05-24
   qubes-core-vchan-xen = throw "'qubes-core-vchan-xen' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   quicksynergy = throw "'quicksynergy' has been removed due to lack of maintenance upstream. Consider using 'deskflow' instead."; # Added 2025-06-18
+  quorum = throw "'quorum' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-07
   qv2ray = throw "'qv2ray' has been removed as it was unmaintained"; # Added 2025-06-03
   radicale3 = throw "'radicale3' has been renamed to/replaced by 'radicale'"; # Converted to throw 2025-10-27
   railway-travel = throw "'railway-travel' has been renamed to/replaced by 'diebahn'"; # Converted to throw 2025-10-27
