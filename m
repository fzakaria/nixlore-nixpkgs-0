From: =?utf-8?q?S=C3=A9bastien_Guimmara?= <sebastien.guimmara@oslandia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-color-output: fix binary name
Date: Fri, 22 Aug 2025 13:49:28 +0000
Message-ID: <435885.patch.bd8730182360@nixpkgs.nixlore.dev>
In-Reply-To: <435885@nixpkgs.nixlore.dev>
References: <435885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435885/commits/bd8730182360577a13948e818dff60c24e10652b
X-GitHub-Login: sguimmara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-color-output/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/do/docker-color-output/package.nix b/pkgs/by-name/do/docker-color-output/package.nix
index 9008d9ac70f1..a5a29249beb4 100644
--- a/pkgs/by-name/do/docker-color-output/package.nix
+++ b/pkgs/by-name/do/docker-color-output/package.nix
@@ -16,6 +16,10 @@ buildGoModule rec {
     hash = "sha256-r11HNRXnmTC1CJR871sX7xW9ts9KAu1+azwIwXH09qg=";
   };
 
+  postInstall = ''
+    mv $out/bin/cli $out/bin/docker-color-output
+  '';
+
   vendorHash = null;
 
   passthru = {
