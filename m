From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghr-cli: use system sqlite
Date: Sat, 07 Nov 2026 15:06:56 +0000
Message-ID: <584532.patch.49ab30bd322a@nixpkgs.nixlore.dev>
In-Reply-To: <584532@nixpkgs.nixlore.dev>
References: <584532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584532/commits/49ab30bd322ab82fe9e8f0a23bb5e827339d31eb
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghr-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gh/ghr-cli/package.nix b/pkgs/by-name/gh/ghr-cli/package.nix
index 712bc69e3a17..919cb0089b32 100644
--- a/pkgs/by-name/gh/ghr-cli/package.nix
+++ b/pkgs/by-name/gh/ghr-cli/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   gitMinimal,
+  sqlite,
   versionCheckHook,
 }:
 
@@ -22,6 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-si8sQXC/F6PYYgGh7PT3jxKmLBzmp3QzlH1szYerA4k=";
 
+  buildInputs = [ sqlite ];
+
   passthru.updateScript = nix-update-script { };
 
   nativeCheckInputs = [
