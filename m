From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goperf: add __darwinAllowLocalNetworking
Date: Mon, 19 Oct 2026 00:17:40 +0000
Message-ID: <575804.patch.4ad078b34e83@nixpkgs.nixlore.dev>
In-Reply-To: <575804@nixpkgs.nixlore.dev>
References: <575804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575804/commits/4ad078b34e83a76024b98006f6248bf43a609f73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goperf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/goperf/package.nix b/pkgs/by-name/go/goperf/package.nix
index 2c1081e40fad..8d93b3b0cd42 100644
--- a/pkgs/by-name/go/goperf/package.nix
+++ b/pkgs/by-name/go/goperf/package.nix
@@ -19,6 +19,9 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-caW4rox/r2eq0HxACaAsuDLAeGIKUiLgKtJol8OXzDE=";
 
+  # httptest: failed to listen on a port
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = writeShellScript "update-goperf" ''
     export UPDATE_NIX_ATTR_PATH=goperf
     ${lib.escapeShellArgs (unstableGitUpdater {
