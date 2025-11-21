From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.virtualkeyboard: cap build parallelism to 4
Date: Fri, 21 Nov 2025 13:54:01 +0000
Message-ID: <463753.patch.a9a250b78db3@nixpkgs.nixlore.dev>
In-Reply-To: <463753@nixpkgs.nixlore.dev>
References: <463753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463753/commits/a9a250b78db3b1168305db13e316281f99b9a260
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible workaround for https://github.com/NixOS/nixpkgs/issues/436698

My (admittedly nonscientific) tests suggest the nondeterminism
doesn't show up with up to 4 cores, and the additional benefit
of more cores probably starts to taper off at that point anyway.
---
 pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
index 4c9f449f5a19..038a868e8b14 100644
--- a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
@@ -16,4 +16,8 @@ qtModule {
     hunspell
   ];
   nativeBuildInputs = [ pkg-config ];
+  preBuild = ''
+    # Max 4 cores as workaround for https://github.com/NixOS/nixpkgs/issues/463706
+    NIX_BUILD_CORES=$(echo -ne "$NIX_BUILD_CORES\n4" | sort -n | head -1)
+  '';
 }
