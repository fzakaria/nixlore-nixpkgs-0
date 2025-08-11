From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humility: don't build xtask
Date: Mon, 11 Aug 2025 14:29:44 +0000
Message-ID: <432829.patch.0c83469d75d6@nixpkgs.nixlore.dev>
In-Reply-To: <432829@nixpkgs.nixlore.dev>
References: <432829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432829/commits/0c83469d75d62a1a0185d7744ff1f8b05be9bb7e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/humility/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hu/humility/package.nix b/pkgs/by-name/hu/humility/package.nix
index ce6ac688a24b..4a33c1058933 100644
--- a/pkgs/by-name/hu/humility/package.nix
+++ b/pkgs/by-name/hu/humility/package.nix
@@ -30,6 +30,9 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-GZkHPoDKiqTVwRAWXXbELXC1I/KRO+9sshY8/rGbA4A=";
 
+  # Prevent building and installing xtask, as it's a developer utility not intended for the end user
+  cargoBuildFlags = [ "-p humility-cli" ];
+
   meta = with lib; {
     description = "Debugger for Hubris";
     mainProgram = "humility";
