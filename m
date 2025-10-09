From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskwarrior2: fix build with cmake>=4
Date: Thu, 09 Oct 2025 05:25:55 +0000
Message-ID: <450177.patch.b9fb68b627ac@nixpkgs.nixlore.dev>
In-Reply-To: <450177@nixpkgs.nixlore.dev>
References: <450177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450177/commits/b9fb68b627ac173fadc00a1fce965040d662a8af
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskwarrior2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/taskwarrior2/package.nix b/pkgs/by-name/ta/taskwarrior2/package.nix
index db6eed2e2081..91e801cc0bb9 100644
--- a/pkgs/by-name/ta/taskwarrior2/package.nix
+++ b/pkgs/by-name/ta/taskwarrior2/package.nix
@@ -35,6 +35,11 @@ stdenv.mkDerivation rec {
     installShellFiles
   ];
 
+  cmakeFlags = [
+    # Fix build with cmake>=4
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
   doCheck = true;
   preCheck = ''
     patchShebangs --build test
