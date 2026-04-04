From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfreebuds: install desktop entry
Date: Sat, 04 Apr 2026 13:53:16 +0000
Message-ID: <506629.patch.16942052b7c6@nixpkgs.nixlore.dev>
In-Reply-To: <506629@nixpkgs.nixlore.dev>
References: <506629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506629/commits/16942052b7c610eca7db28242da482f88baeefc2
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfreebuds/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openfreebuds/package.nix b/pkgs/by-name/op/openfreebuds/package.nix
index f8c259042295..62ccf9cc3123 100644
--- a/pkgs/by-name/op/openfreebuds/package.nix
+++ b/pkgs/by-name/op/openfreebuds/package.nix
@@ -67,6 +67,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
+  postInstall = ''
+    mkdir -p "$out/share/applications"
+    mv openfreebuds_qt/assets/pw.mmk.OpenFreebuds.desktop "$out/share/applications"
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
