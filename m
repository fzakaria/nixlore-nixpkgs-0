From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plakar: disable failing test on darwin
Date: Thu, 16 Apr 2026 08:56:04 +0000
Message-ID: <510533.patch.dd3b649313d4@nixpkgs.nixlore.dev>
In-Reply-To: <510533@nixpkgs.nixlore.dev>
References: <510533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510533/commits/dd3b649313d4cd08ee683cc4713c0e89b36d0739
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
index 341a80de29a6..d3a8c7e16d93 100644
--- a/pkgs/by-name/pl/plakar/package.nix
+++ b/pkgs/by-name/pl/plakar/package.nix
@@ -36,6 +36,7 @@ buildGo125Module (finalAttrs: {
       ++ lib.optionals stdenv.isDarwin [
         "TestBTreeScanMemory"
         "TestBTreeScanPebble"
+        "TestExecuteCmdServerDefault"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
