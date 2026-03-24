From: =?utf-8?q?=E7=B6=BE?= <aya@fubuki.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asusctl: fix asus-shutdown service
Date: Tue, 24 Mar 2026 01:26:19 +0000
Message-ID: <502891.patch.755eeb67f105@nixpkgs.nixlore.dev>
In-Reply-To: <502891@nixpkgs.nixlore.dev>
References: <502891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502891/commits/755eeb67f1050940b4eae6e3f4a042f9d44bf642
X-GitHub-Login: laxect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asusctl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
index 93b1397178c6..2424512c0cb7 100644
--- a/pkgs/by-name/as/asusctl/package.nix
+++ b/pkgs/by-name/as/asusctl/package.nix
@@ -50,6 +50,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail /usr/bin/asusd $out/bin/asusd \
       --replace-fail /bin/sleep ${lib.getExe' coreutils "sleep"}
 
+    substituteInPlace data/asus-shutdown.service \
+      --replace-fail /usr/bin/asus-shutdown $out/bin/asus-shutdown
+
     substituteInPlace Makefile \
       --replace-fail /usr/bin/grep ${lib.getExe gnugrep}
 
