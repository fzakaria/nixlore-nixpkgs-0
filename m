From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] love: add meta.mainProgram and maintainers
Date: Fri, 26 Sep 2025 09:33:02 +0000
Message-ID: <446288.patch.0b76e8fd47ca@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/0b76e8fd47ca36505e44f6e390221a18bb13c316
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add missing meta.mainProgram attribute to fix CI evaluation warnings
- Add dannydannydanny to maintainer list in alphabetical order
- Add maintainers section to love package with raskin and dannydannydanny
- Fix formatting issues for treefmt compliance

This resolves the x86_64 CI evaluation failures that were caused by
the deprecated getExe behavior warning.
---
 maintainers/maintainer-list.nix           | 5 +++++
 pkgs/development/interpreters/love/11.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8d1f4db69beb..e43b6d6f88a4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5752,6 +5752,11 @@
     name = "Dan Nixon";
     matrix = "@dannixon:matrix.org";
   };
+  dannydannydanny = {
+    name = "Daniel Thoren";
+    github = "dannydannydanny";
+    githubId = 16453674;
+  };
   dansbandit = {
     github = "dansbandit";
     githubId = 4530687;
diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 6c9c1ad22bf3..f4ab51f1892b 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -130,5 +130,10 @@ stdenv.mkDerivation rec {
     homepage = "https://love2d.org/";
     license = licenses.zlib;
     platforms = platforms.unix;
+    mainProgram = "love";
+    maintainers = with maintainers; [
+      raskin
+      dannydannydanny
+    ];
   };
 }
