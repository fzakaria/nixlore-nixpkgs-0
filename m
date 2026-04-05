From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: restore removing precompiled files
Date: Sun, 05 Apr 2026 13:49:24 +0000
Message-ID: <506952.patch.390305dec967@nixpkgs.nixlore.dev>
In-Reply-To: <506952@nixpkgs.nixlore.dev>
References: <506952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506952/commits/390305dec96758d4436554fa32ba32ab687d791d
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To ensure that they are built from source. Incorrectly removed in
ccbb7532f0919b06649d7eea0bb43dd6d4330062.
---
 pkgs/by-name/ll/llama-cpp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 7e9feed798ad..e484258022f9 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -99,6 +99,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   patches = [ ];
 
+  postPatch = ''
+    find tools/server/public -type f -not -name loading.html -delete # remove pre-compiled assets
+  '';
+
   nativeBuildInputs = [
     cmake
     installShellFiles
