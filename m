From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monkeysAudio: add web archive URL for source
Date: Sun, 23 Nov 2025 16:46:46 +0000
Message-ID: <464320.patch.f1efdd7142f0@nixpkgs.nixlore.dev>
In-Reply-To: <464320@nixpkgs.nixlore.dev>
References: <464320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464320/commits/f1efdd7142f061ca113a6f70308cb9a1a789ecf7
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only hosts the latest version which immediately breaks fetching
the source once an update arrives.
---
 pkgs/by-name/mo/monkeysAudio/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/monkeysAudio/package.nix b/pkgs/by-name/mo/monkeysAudio/package.nix
index 2cbf5e467743..a4fb129cd245 100644
--- a/pkgs/by-name/mo/monkeysAudio/package.nix
+++ b/pkgs/by-name/mo/monkeysAudio/package.nix
@@ -10,7 +10,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "monkeys-audio";
 
   src = fetchzip {
-    url = "https://monkeysaudio.com/files/MAC_${builtins.concatStringsSep "" (lib.strings.splitString "." finalAttrs.version)}_SDK.zip";
+    urls =
+      let
+        url = "https://monkeysaudio.com/files/MAC_${builtins.concatStringsSep "" (lib.strings.splitString "." finalAttrs.version)}_SDK.zip";
+      in
+      [
+        url
+        "https://web.archive.org/web/0/${url}"
+      ];
     hash = "sha256-m6CG0Ar6w2fF4h3CjVsdjWWHxau2Cl3iqxh4JLH+91k=";
     stripRoot = false;
   };
