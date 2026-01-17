From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goconvey: adopt modern best practices
Date: Sat, 17 Jan 2026 08:39:54 +0000
Message-ID: <480949.patch.78af9c9e3dbf@nixpkgs.nixlore.dev>
In-Reply-To: <480949@nixpkgs.nixlore.dev>
References: <480949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480949/commits/78af9c9e3dbf0fdd636335dc309ad813396596e5
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use finalAttrs pattern instead of plain buildGo124Module
- Add nix-update-script for easier updates
- Add changelog URL to meta
---
 pkgs/by-name/go/goconvey/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goconvey/package.nix b/pkgs/by-name/go/goconvey/package.nix
index 8b2d69f3bbf4..1c3c33676517 100644
--- a/pkgs/by-name/go/goconvey/package.nix
+++ b/pkgs/by-name/go/goconvey/package.nix
@@ -5,9 +5,10 @@
   # 'vendor/golang.org/x/tools/internal/tokeninternal/tokeninternal.go:64:9: invalid array length -delta * delta (constant -256 of type int64)'
   # Wait for upstream to update their vendored dependencies before unpinning.
   buildGo124Module,
+  nix-update-script,
 }:
 
-buildGo124Module {
+buildGo124Module (finalAttrs: {
   pname = "goconvey";
   version = "1.8.1-unstable-2024-03-06";
 
@@ -31,11 +32,17 @@ buildGo124Module {
     "-short"
   ];
 
+  # goconvey doesn't support --version flag
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Go testing in the browser. Integrates with `go test`. Write behavioral tests in Go";
     mainProgram = "goconvey";
     homepage = "https://github.com/smartystreets/goconvey";
+    changelog = "https://github.com/smartystreets/goconvey/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ vdemeester ];
   };
-}
+})
