From: "alsaghir" <ahmedalsaghirxyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-app: fix libssl/onnxruntime loading
Date: Sun, 01 Nov 2026 11:50:51 +0000
Message-ID: <581720.patch.bf400370f2fc@nixpkgs.nixlore.dev>
In-Reply-To: <581720@nixpkgs.nixlore.dev>
References: <581720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581720/commits/bf400370f2fc30b01085a9c043e61ae69e438af7
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-app/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
index a231170516a5..2d993fdbf304 100644
--- a/pkgs/by-name/gi/github-copilot-app/package.nix
+++ b/pkgs/by-name/gi/github-copilot-app/package.nix
@@ -78,6 +78,13 @@ stdenv.mkDerivation {
     libayatana-appindicator
   ];
 
+  # Microsoft.AI.Foundry.Local.Core.so dlopen()s libssl; its RUNPATH is only $ORIGIN,
+  # and autoPatchelf replaces it, so re-add $ORIGIN for the bundled libonnxruntime.so.
+  appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [
+    "$ORIGIN"
+    "${lib.getLib openssl_3_5}/lib"
+  ];
+
   dontStrip = true;
   strictDeps = true;
   __structuredAttrs = true;
