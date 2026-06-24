From: "gbhu753" <gbhu753@aucklanduni.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] modctl: fix install check on aarch64-darwin
Date: Wed, 24 Jun 2026 13:26:20 +0000
Message-ID: <534946.patch.cacd8e4dbbc3@nixpkgs.nixlore.dev>
In-Reply-To: <534946@nixpkgs.nixlore.dev>
References: <534946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534946/commits/cacd8e4dbbc39926977c68cb1ba9b0de86e3ae2d
X-GitHub-Login: GBHU753
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

modctl creates a ~/.modctl directory before running any cobra command.
Go's os/user package doesn't respect $HOME on darwin and does system calls
directly, so the installCheckPhase fails there.

Pass --log-dir and --storage-dir pointing at $TMPDIR to avoid touching $HOME.
---
 pkgs/by-name/mo/modctl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/modctl/package.nix b/pkgs/by-name/mo/modctl/package.nix
index cc7225ebe2dc..bb82464ff705 100644
--- a/pkgs/by-name/mo/modctl/package.nix
+++ b/pkgs/by-name/mo/modctl/package.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
   installCheckPhase = ''
     runHook preInstallCheck
     $out/bin/modctl --help > /dev/null
-    $out/bin/modctl version 2>&1 | grep -q "v${version}"
+    $out/bin/modctl version --log-dir="$TMPDIR" --storage-dir="$TMPDIR" 2>&1 | grep -q "v${version}"
     runHook postInstallCheck
   '';
 
