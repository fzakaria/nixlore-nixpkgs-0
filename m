From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: fix incorrectly using mkRenamedOptionModule in submodule
Date: Tue, 21 Apr 2026 14:38:04 +0000
Message-ID: <512107.patch.7c34ac47698a@nixpkgs.nixlore.dev>
In-Reply-To: <512107@nixpkgs.nixlore.dev>
References: <512107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512107/commits/7c34ac47698ab30ef083ad712924799d1eb7dbb5
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/issues/96006, this does not work as
expected.

The warning trace will be emitted regardless of whether the option is
set, rendering it pointless. It does not work at the top-level either
(i.e. as `"security" "acme" "defaults" "credentialsFile"`), As such,
remove it entirely.
---
 nixos/modules/security/acme/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 2a2e816512e9..b5de6e9e8d94 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -677,10 +677,6 @@ let
       };
     in
     {
-      imports = [
-        (lib.mkRenamedOptionModule [ "credentialsFile" ] [ "environmentFile" ])
-      ];
-
       options = {
         validMinDays = lib.mkOption {
           type = lib.types.nullOr lib.types.int;
