From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleport_18: fix build by pinning Go 1.26
Date: Mon, 09 Nov 2026 22:32:56 +0000
Message-ID: <585741.patch.38a57aadea65@nixpkgs.nixlore.dev>
In-Reply-To: <585741@nixpkgs.nixlore.dev>
References: <585741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585741/commits/38a57aadea65e4481ee5808e9bce82b1c8891a4e
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/te/teleport_18/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teleport_18/package.nix b/pkgs/by-name/te/teleport_18/package.nix
index c7a0698b7aab..5093fc9450d7 100644
--- a/pkgs/by-name/te/teleport_18/package.nix
+++ b/pkgs/by-name/te/teleport_18/package.nix
@@ -1,6 +1,6 @@
 {
   buildTeleport,
-  buildGoModule,
+  buildGo126Module,
   wasm-bindgen-cli_0_2_122,
   withRdpClient ? true,
   extPatches ? [ ],
@@ -14,6 +14,10 @@ buildTeleport {
   cargoHash = "sha256-cjks+Gv4CdlqWaJFFeyFsIuc3KsE7A/1MEDQB36pTkk=";
 
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_122;
-  buildGoModule = buildGoModule;
+  # Go is pinned for github.com/charlievieth/strcase, which panics at
+  # startup unless its Unicode tables exactly match the Go compiler's
+  # unicode.Version:
+  #   panic: strcase.UnicodeVersion "15.0.0" != unicode.Version "17.0.0"
+  buildGoModule = buildGo126Module; # upgrade manually; do not unpin
   inherit withRdpClient extPatches;
 }
