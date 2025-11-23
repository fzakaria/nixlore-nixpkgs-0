From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6.qttranslations: make sure we don't leak any build deps
Date: Sun, 23 Nov 2025 19:47:14 +0000
Message-ID: <464361.patch.cf473c5ee205@nixpkgs.nixlore.dev>
In-Reply-To: <464361@nixpkgs.nixlore.dev>
References: <464361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464361/commits/cf473c5ee2051a4dd53258e615d5f0bfc1607785
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qttranslations.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qttranslations.nix b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
index 7b6457d8abc0..b607362023cd 100644
--- a/pkgs/development/libraries/qt-6/modules/qttranslations.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
@@ -6,5 +6,7 @@
 qtModule {
   pname = "qttranslations";
   nativeBuildInputs = [ qttools ];
+  separateDebugInfo = false;
   outputs = [ "out" ];
+  allowedReferences = [ "out" ];
 }
