From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wayvr: install desktop file and icon
Date: Sun, 15 Mar 2026 19:49:13 +0000
Message-ID: <500189.patch.3f7e2ac81ef4@nixpkgs.nixlore.dev>
In-Reply-To: <500189@nixpkgs.nixlore.dev>
References: <500189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500189/commits/3f7e2ac81ef441784d6fe1a2df875364852e3fb4
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/wa/wayvr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index 4973bc262b3c..1272aa1af426 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -75,6 +75,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals withOpenVR [ "openvr" ];
 
+  postInstall = ''
+    install -D wayvr/wayvr.desktop -t $out/share/applications
+    install -D wayvr/wayvr.svg -t $out/share/icons/hicolor/scalable/apps
+  '';
+
   passthru = {
     tests.testVersion = testers.testVersion { package = wayvr; };
 
