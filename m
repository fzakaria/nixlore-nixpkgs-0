From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-runner: add sqlite to buildinputs
Date: Wed, 03 Sep 2025 00:04:28 +0000
Message-ID: <439745.patch.27ffe5c29cec@nixpkgs.nixlore.dev>
In-Reply-To: <439745@nixpkgs.nixlore.dev>
References: <439745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439745/commits/27ffe5c29cecd8e9cce3897a77ec1942a6608253
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-runner/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vs/vscode-runner/package.nix b/pkgs/by-name/vs/vscode-runner/package.nix
index e01b2dafcc22..6e3f5b89b2e9 100644
--- a/pkgs/by-name/vs/vscode-runner/package.nix
+++ b/pkgs/by-name/vs/vscode-runner/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildDartApplication,
   kdePackages,
+  sqlite,
 }:
 
 let
@@ -27,6 +28,8 @@ buildDartApplication {
     "bin/vscode_runner" = "bin/vscode_runner.dart";
   };
 
+  buildInputs = [ sqlite ];
+
   postInstall = ''
     substituteInPlace ./package/codes.merritt.vscode_runner.service \
       --replace-fail "Exec=" "Exec=$out/bin/vscode_runner"
