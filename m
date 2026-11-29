From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ethernet-connection-status: ensure the build respects deployment target
Date: Sun, 29 Nov 2026 16:22:56 +0000
Message-ID: <595107.patch.c4828ce447c2@nixpkgs.nixlore.dev>
In-Reply-To: <595107@nixpkgs.nixlore.dev>
References: <595107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595107/commits/c4828ce447c2098896df910f4db0f0913f5faba8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `-platform_version` to the linker correctly sets the metadata,
but using `-target` is necessary to ensure that availability checks are
implemented and enforced by the Swift compiler.

(cherry picked from commit b7ca7909b0618c3ca7736987300461919bbdffce)
---
 pkgs/by-name/et/ethernet-connection-status/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/ethernet-connection-status/package.nix b/pkgs/by-name/et/ethernet-connection-status/package.nix
index feef09bc631a..5052eedd6d37 100644
--- a/pkgs/by-name/et/ethernet-connection-status/package.nix
+++ b/pkgs/by-name/et/ethernet-connection-status/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       -swift-version 5 \
       -parse-as-library \
       -module-name EthernetConnectionStatus \
-      -Xlinker -platform_version -Xlinker macos -Xlinker 13.0 -Xlinker 14.0 \
+      -target ${stdenv.hostPlatform.swift.triple} \
       -framework AppKit \
       -framework Foundation \
       -framework SwiftUI \
