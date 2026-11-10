From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrode-scanner: fix build with system aws-lc
Date: Tue, 10 Nov 2026 18:19:02 +0000
Message-ID: <586310.patch.6639a6e5b6e2@nixpkgs.nixlore.dev>
In-Reply-To: <586310@nixpkgs.nixlore.dev>
References: <586310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586310/commits/6639a6e5b6e2906c17406b6e64abf7610b50f832
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrode-scanner/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/corrode-scanner/package.nix b/pkgs/by-name/co/corrode-scanner/package.nix
index acb1c2dcd2cb..cdbbb7bf5d35 100644
--- a/pkgs/by-name/co/corrode-scanner/package.nix
+++ b/pkgs/by-name/co/corrode-scanner/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  aws-lc,
+  pkg-config,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
@@ -21,6 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-0iKzigRLfnepGs2DMnYEWA4FwfRUegu+i64EbE881Qs=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   doInstallCheck = true;
