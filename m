From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp: make deterministic, fix output mismatches
Date: Mon, 13 Oct 2025 17:56:57 +0000
Message-ID: <451738.patch.43d66cda3db7@nixpkgs.nixlore.dev>
In-Reply-To: <451738@nixpkgs.nixlore.dev>
References: <451738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451738/commits/43d66cda3db79f6044674d676e4a12e39af1473a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/am/amp/package.nix b/pkgs/by-name/am/amp/package.nix
index dd9d12d1b6ff..c858702bcd3c 100644
--- a/pkgs/by-name/am/amp/package.nix
+++ b/pkgs/by-name/am/amp/package.nix
@@ -37,6 +37,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  cargoBuildFlags = [ "--locked" ];
+  RUSTFLAGS = [
+    "-C debuginfo=0"
+  ];
+
   meta = {
     description = "Modern text editor inspired by Vim";
     homepage = "https://amp.rs";
