From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disk_indicator: fix build with gcc15
Date: Fri, 10 Apr 2026 06:08:52 +0000
Message-ID: <508538.patch.a67edb0ef152@nixpkgs.nixlore.dev>
In-Reply-To: <508538@nixpkgs.nixlore.dev>
References: <508538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508538/commits/a67edb0ef15257a00c11a705862a1e74ac995801
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/disk_indicator/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/disk_indicator/package.nix b/pkgs/by-name/di/disk_indicator/package.nix
index 8de9b94a97f1..01cb82f987ce 100644
--- a/pkgs/by-name/di/disk_indicator/package.nix
+++ b/pkgs/by-name/di/disk_indicator/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation {
     substituteInPlace Makefile --replace "-Werror" ""
     # avoid host-specific options
     substituteInPlace Makefile --replace "-march=native" ""
+    # fix signal handler signature
+    substituteInPlace src/main.c --replace-fail "void handle_signal()" "void handle_signal(int sig)"
   '';
 
   postConfigure = ''
