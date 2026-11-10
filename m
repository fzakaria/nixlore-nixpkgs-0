From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcom: fix build with system sqlite
Date: Tue, 10 Nov 2026 16:25:04 +0000
Message-ID: <586228.patch.834bd8260c0e@nixpkgs.nixlore.dev>
In-Reply-To: <586228@nixpkgs.nixlore.dev>
References: <586228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586228/commits/834bd8260c0e87f91cc5ef2de929947382ba7d1d
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcom/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/hc/hcom/package.nix b/pkgs/by-name/hc/hcom/package.nix
index 7e7d311f5a24..3a3c7fcd08f0 100644
--- a/pkgs/by-name/hc/hcom/package.nix
+++ b/pkgs/by-name/hc/hcom/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  sqlite,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
@@ -21,6 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-cGhssU75BrNmHqxYWvqRcjNxB70rxYHXBz3hZDY+was=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
   doCheck = true;
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
