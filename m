From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsmon-go: drop
Date: Thu, 03 Sep 2026 09:01:17 +0000
Message-ID: <559448.patch.73e609f72b46@nixpkgs.nixlore.dev>
In-Reply-To: <559448@nixpkgs.nixlore.dev>
References: <559448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559448/commits/73e609f72b464a434b0b46581ab18914050b443d
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it: https://github.com/jonpulsifer/dnsmon-go
---
 pkgs/by-name/dn/dnsmon-go/package.nix | 32 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/dn/dnsmon-go/package.nix

diff --git a/pkgs/by-name/dn/dnsmon-go/package.nix b/pkgs/by-name/dn/dnsmon-go/package.nix
deleted file mode 100644
index 2757812bf968..000000000000
--- a/pkgs/by-name/dn/dnsmon-go/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  libpcap,
-}:
-
-buildGoModule {
-  pname = "dnsmon-go";
-  version = "0-unstable-2022-05-13";
-
-  src = fetchFromGitHub {
-    owner = "jonpulsifer";
-    repo = "dnsmon-go";
-    rev = "ec1d59f1f1314ce310ad4c04d2924e0ebd857f1d";
-    hash = "sha256-lAJ2bjs5VLzrHd09eFK4X0V/cCee2QsgdgiKq+y2c10=";
-  };
-
-  vendorHash = "sha256-aiX+NGUsFK0N9vC5baAHHMr28CbF5Xa4WgYLFFLBYTs=";
-
-  buildInputs = [
-    libpcap
-  ];
-
-  meta = {
-    description = "Tool to collect DNS traffic";
-    homepage = "https://github.com/jonpulsifer/dnsmon-go";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "dnsmon-go";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..e17e1abf1c26 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -692,6 +692,7 @@ mapAliases {
   dleyna-renderer = throw "'dleyna-renderer' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-server = throw "'dleyna-server' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dnscrypt-proxy2 = throw "'dnscrypt-proxy2' has been renamed to/replaced by 'dnscrypt-proxy'"; # Converted to throw 2025-10-27
+  dnsmon-go = throw "'dnsmon-go' has been removed because upstream archived the project in August 2025."; # Added 2026-09-02
   docker-distribution = throw "'docker-distribution' has been renamed to/replaced by 'distribution'"; # Converted to throw 2025-10-27
   docker-machine-hyperkit = throw "docker-machine-hyperkit has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
   docker-sync = throw "'docker-sync' has been removed because it was broken and unmaintained"; # Added 2025-08-26
