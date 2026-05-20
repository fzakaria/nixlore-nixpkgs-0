From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter.buildFlutterApplication: Restore "universal" targetFlutterPlatform option
Date: Wed, 20 May 2026 03:52:10 +0000
Message-ID: <522138.patch.93184d719dc1@nixpkgs.nixlore.dev>
In-Reply-To: <522138@nixpkgs.nixlore.dev>
References: <522138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522138/commits/93184d719dc15b3eb2d6ec2374f8c6c4bf814e61
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/build-support/build-flutter-application.nix         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index a2adc097947e..53ad58b8b303 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -158,6 +158,8 @@ lib.extendMkDerivation {
       };
     in
     {
+      inherit universal;
+
       linux = universal // {
         outputs = universal.outputs or [ ] ++ [ "debug" ];
 
