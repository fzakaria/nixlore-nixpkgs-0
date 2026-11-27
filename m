From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metasploit: fix CVE-2026-130336
Date: Fri, 27 Nov 2026 14:15:31 +0000
Message-ID: <594193.patch.ee4558379bd8@nixpkgs.nixlore.dev>
In-Reply-To: <594193@nixpkgs.nixlore.dev>
References: <594193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594193/commits/ee4558379bd842fbe4b152ffc50c8eea57e4249b
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master already contains the fix
---
 pkgs/tools/security/metasploit/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
index 79373b655e7e..8058190ae463 100644
--- a/pkgs/tools/security/metasploit/default.nix
+++ b/pkgs/tools/security/metasploit/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   makeWrapper,
   ruby,
   bundlerEnv,
@@ -27,6 +28,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7u03A8H5vLQXekVLQ6oQtLwC6SW0JLqk37GUyjgtiZU=";
   };
 
+  patches = [
+    # Fix CVE-2026-130336: Eval injection in HWBridge custom method names
+    (fetchpatch {
+      url = "https://github.com/rapid7/metasploit-framework/commit/e714a271cec0715050b556f28af4463e71293d2e.patch";
+      hash = "sha256-mp4eOS8wl5amrlW2LYftR3ZqDkmcpXivsLKx8XmBcok=";
+    })
+  ];
+
   nativeBuildInputs = [
     makeWrapper
   ];
