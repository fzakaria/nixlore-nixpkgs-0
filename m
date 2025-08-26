From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unityhub: disable auto updater
Date: Tue, 26 Aug 2025 04:24:21 +0000
Message-ID: <437005.patch.bfc9dfd92d87@nixpkgs.nixlore.dev>
In-Reply-To: <437005@nixpkgs.nixlore.dev>
References: <437005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437005/commits/bfc9dfd92d873a7dc6d4c8acfff864720bea87c4
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unityhub/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index d00cbe840221..ce8e2c3ba2d2 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -139,6 +139,11 @@ stdenv.mkDerivation rec {
     substituteInPlace $out/share/applications/unityhub.desktop \
       --replace-fail /opt/unityhub/unityhub $out/opt/unityhub/unityhub
 
+    # This file is used by auto updater to determine whether this install is
+    # a .deb, .rpm, etc. Remove this to disable the auto updater, which auto
+    # downloads the update, in addition to being useless.
+    rm $out/opt/unityhub/resources/package-type
+
     runHook postInstall
   '';
 
