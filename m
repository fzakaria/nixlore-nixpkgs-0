From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] flutter.buildFlutterApplication: Restore "universal" targetFlutterPlatform option
Date: Fri, 14 Aug 2026 07:15:32 +0000
Message-ID: <552567.patch.1b5ba9673702@nixpkgs.nixlore.dev>
In-Reply-To: <552567@nixpkgs.nixlore.dev>
References: <552567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552567/commits/1b5ba967370269261bf2bd5b4ebc74f694a00311
X-GitHub-Login: ghost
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
 
