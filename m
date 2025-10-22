From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: Add wantedBy with multi-user.target for acme-order-renew-* services
Date: Wed, 22 Oct 2025 11:28:27 +0000
Message-ID: <454526.patch.d5aa0990fa64@nixpkgs.nixlore.dev>
In-Reply-To: <454526@nixpkgs.nixlore.dev>
References: <454526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454526/commits/d5aa0990fa646c5992f90b3b7e6ebd6aafec82ae
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before https://github.com/NixOS/nixpkgs/pull/422076 it was possible to wait for multi-user.target inside NixOS tests to ensure a proper ACME certificate has been issued.
This is no longer the case, as relying on the service itself no longer works, because the unit goes into inactive state after it is done.
---
 nixos/modules/security/acme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 952637d471c3..3d1b1d2301c5 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -439,6 +439,7 @@ let
         ];
         # Ensure that certificates are generated if people use `security.acme.certs`
         # without having/declaring other systemd units that depend on the cert.
+        wantedBy = [ "multi-user.target" ];
 
         path = with pkgs; [
           lego
