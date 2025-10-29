From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyflix: fix build
Date: Wed, 29 Oct 2025 10:23:15 +0000
Message-ID: <456696.patch.ad352bf18008@nixpkgs.nixlore.dev>
In-Reply-To: <456696@nixpkgs.nixlore.dev>
References: <456696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456696/commits/ad352bf180084853a170b3f5c9b392e6c830b407
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyflix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/je/jellyflix/package.nix b/pkgs/by-name/je/jellyflix/package.nix
index 15a20de0fa00..d68c7cb0503c 100644
--- a/pkgs/by-name/je/jellyflix/package.nix
+++ b/pkgs/by-name/je/jellyflix/package.nix
@@ -25,6 +25,9 @@ flutter332.buildFlutterApplication rec {
       --replace-fail "} on DioException catch (_) {
           return _.response!.statusCode ?? 400;" "} on DioException catch (e) {
           return e.response!.statusCode ?? 400;"
+
+    substituteInPlace linux/CMakeLists.txt \
+      --replace-fail "-Werror" ""
   '';
 
   postInstall = ''
