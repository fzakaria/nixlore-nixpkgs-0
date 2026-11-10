From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxmox-auto-install-assistant: fix build with system zstd
Date: Tue, 10 Nov 2026 20:33:17 +0000
Message-ID: <586375.patch.1a6023f1c119@nixpkgs.nixlore.dev>
In-Reply-To: <586375@nixpkgs.nixlore.dev>
References: <586375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586375/commits/1a6023f1c119b5d90e6fb6e0e7959cc196a500e2
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
index 593c320bbf23..25c58faa2fe9 100644
--- a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
+++ b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
@@ -7,6 +7,7 @@
   libxcrypt,
   libisoburn,
   versionCheckHook,
+  zstd,
 }:
 
 let
@@ -58,6 +59,7 @@ rustPlatform.buildRustPackage {
   buildInputs = [
     libxcrypt
     openssl.dev
+    zstd
   ];
 
   propagatedBuildInputs = [ libisoburn ];
