From: "Yuri" <hi@yuri.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix Darwin build error
Date: Mon, 24 Nov 2025 10:39:31 +0000
Message-ID: <464527.patch.ad7f7d94d72e@nixpkgs.nixlore.dev>
In-Reply-To: <464527@nixpkgs.nixlore.dev>
References: <464527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464527/commits/ad7f7d94d72eba645c4661cf91fe8432d687be37
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0fda0e38cfb6949fde8a0917fcd89f759b01de13)
---
 pkgs/by-name/fe/feishin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index ed119794589a..92290819e4c4 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -97,7 +97,7 @@ buildNpmPackage {
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/{Applications,bin}
-    cp -r release/build/**/Feishin.app $out/Applications/
+    cp -r dist/**/Feishin.app $out/Applications/
     makeWrapper $out/Applications/Feishin.app/Contents/MacOS/Feishin $out/bin/feishin
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
