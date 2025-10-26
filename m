From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] servo: disable lto on darwin
Date: Sun, 26 Oct 2025 08:52:39 +0000
Message-ID: <455758.patch.10db7e0b56b1@nixpkgs.nixlore.dev>
In-Reply-To: <455758@nixpkgs.nixlore.dev>
References: <455758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455758/commits/10db7e0b56b1d4c09796fc2bccad7f3017f6811f
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/servo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 1b0ec55b565d..a07aee490224 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -176,6 +176,11 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
       --prefix LD_LIBRARY_PATH : ${runtimePaths}
   '';
 
+  cargoTestFlags = lib.optionals clangStdenv.hostPlatform.isDarwin [
+    "--config"
+    ''profile.production.lto="off"''
+  ];
+
   passthru = {
     updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
     tests = { inherit (nixosTests) servo; };
