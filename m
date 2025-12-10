From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: fix build (#468388)
Date: Wed, 10 Dec 2025 07:54:24 +0000
Message-ID: <469521.patch.ed4596bd9611@nixpkgs.nixlore.dev>
In-Reply-To: <469521@nixpkgs.nixlore.dev>
References: <469521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469521/commits/ed4596bd96113d9df25619bb0cc886c308ac113c
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-sdk/components.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.nix b/pkgs/by-name/go/google-cloud-sdk/components.nix
index 0362f8ca667c..970ff88433aa 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/components.nix
@@ -6,6 +6,8 @@
   autoPatchelfHook,
   python3,
   libxcrypt-legacy,
+  tcl-8_6,
+  tclPackages,
 }:
 
 let
@@ -177,6 +179,8 @@ let
       ];
       buildInputs = [
         libxcrypt-legacy
+        tcl-8_6
+        tclPackages.tk
       ];
       passthru = {
         dependencies = filterForSystem dependencies;
