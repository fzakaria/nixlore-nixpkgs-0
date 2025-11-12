From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tkey-ssh-agent: Use finalAttrs
Date: Wed, 12 Nov 2025 22:01:46 +0000
Message-ID: <461060.patch.4228ac730882@nixpkgs.nixlore.dev>
In-Reply-To: <461060@nixpkgs.nixlore.dev>
References: <461060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461060/commits/4228ac7308825868360073fcf57ce4d554ef65e2
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkey-ssh-agent/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tk/tkey-ssh-agent/package.nix b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
index b449b6d5fa56..87ffeb31f893 100644
--- a/pkgs/by-name/tk/tkey-ssh-agent/package.nix
+++ b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
@@ -8,14 +8,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "tkey-ssh-agent";
   version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "tillitis";
     repo = "tkey-ssh-agent";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-Uf3VJJfZn4UYX1q79JdaOfrore+L/Mic3whzpP32JV0=";
   };
 
@@ -27,7 +27,7 @@ buildGoModule rec {
 
   ldflags = [
     "-w"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
   ];
 
   passthru = {
@@ -47,10 +47,10 @@ buildGoModule rec {
   meta = with lib; {
     description = "SSH Agent for TKey, the flexible open hardware/software USB security key";
     homepage = "https://tillitis.se/app/tkey-ssh-agent/";
-    changelog = "https://github.com/tillitis/tkey-ssh-agent/releases/tag/v${version}";
+    changelog = "https://github.com/tillitis/tkey-ssh-agent/releases/tag/v${finalAttrs.version}";
     license = licenses.gpl2;
     maintainers = with maintainers; [ bbigras ];
     mainProgram = "tkey-ssh-agent";
     platforms = platforms.all;
   };
-}
+})
