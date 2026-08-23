From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.actual: migrate to systemd-nspawn
Date: Sun, 23 Aug 2026 06:41:52 +0000
Message-ID: <555643.patch.53def581fd67@nixpkgs.nixlore.dev>
In-Reply-To: <555643@nixpkgs.nixlore.dev>
References: <555643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555643/commits/53def581fd67805a5dfca89006e66c6987e7a276
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related: https://github.com/NixOS/nixpkgs/issues/555640

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/actual.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/actual.nix b/nixos/tests/actual.nix
index 77020fc6c47c..103e4fb49c71 100644
--- a/nixos/tests/actual.nix
+++ b/nixos/tests/actual.nix
@@ -3,13 +3,13 @@
   name = "actual";
   meta.maintainers = [ lib.maintainers.oddlama ];
 
-  nodes.machine =
+  containers.machine =
     { ... }:
     {
       services.actual.enable = true;
     };
 
-  nodes.machine2 =
+  containers.machine2 =
     { ... }:
     {
       services.actual = {
