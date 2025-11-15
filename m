From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.scx: add scx_beerland
Date: Sat, 15 Nov 2025 18:21:38 +0000
Message-ID: <461999.patch.8e14a2fa5377@nixpkgs.nixlore.dev>
In-Reply-To: <461999@nixpkgs.nixlore.dev>
References: <461999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461999/commits/8e14a2fa5377dc45d48a6a58286881951b782c46
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/scx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/scx/default.nix b/nixos/tests/scx/default.nix
index d321314b4ef6..6865390737f8 100644
--- a/nixos/tests/scx/default.nix
+++ b/nixos/tests/scx/default.nix
@@ -11,6 +11,7 @@
     services.scx.enable = true;
 
     specialisation = {
+      beerland.configuration.services.scx.scheduler = "scx_beerland";
       bpfland.configuration.services.scx.scheduler = "scx_bpfland";
       cosmos.configuration.services.scx.scheduler = "scx_cosmos";
       flash.configuration.services.scx.scheduler = "scx_flash";
@@ -27,6 +28,7 @@
 
   testScript = ''
     specialisation = [
+      "beerland",
       "bpfland",
       "cosmos",
       "flash",
