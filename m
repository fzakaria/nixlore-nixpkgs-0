From: "emilycares" <emilydoescare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDartApplication: Check if variable is defined
Date: Sun, 17 May 2026 10:43:22 +0000
Message-ID: <521216.patch.5bea21f20153@nixpkgs.nixlore.dev>
In-Reply-To: <521216@nixpkgs.nixlore.dev>
References: <521216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521216/commits/5bea21f20153645e67994fb5d5e446d31a6d4c6d
X-GitHub-Login: emilycares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jaspr_cli: Here the variable is not defined
---
 pkgs/build-support/dart/build-dart-application/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index ed07a06551b5..cd6eee5458af 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -195,7 +195,9 @@ lib.extendMkDerivation {
           builtins.attrValues pubspecLockData.dependencySources;
 
       preConfigure = args.preConfigure or "" + ''
-        ln -sf "$pubspecLockFilePath" pubspec.lock
+        if [[ -n "$pubspecLockFilePath" ]]; then
+          ln -sf "$pubspecLockFilePath" pubspec.lock;
+        fi
       '';
 
       # When stripping, it seems some ELF information is lost and the dart VM cli
