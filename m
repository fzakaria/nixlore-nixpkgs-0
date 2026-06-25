From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] unrar-wrapper: enable tests
Date: Thu, 25 Jun 2026 14:15:32 +0000
Message-ID: <535288.patch.eb31ab22111c@nixpkgs.nixlore.dev>
In-Reply-To: <535288@nixpkgs.nixlore.dev>
References: <535288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535288/commits/eb31ab22111cf52193ae2ec8daa377a7c80eeb17
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar-wrapper/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/un/unrar-wrapper/package.nix b/pkgs/by-name/un/unrar-wrapper/package.nix
index a2fd05464733..e72c856d4678 100644
--- a/pkgs/by-name/un/unrar-wrapper/package.nix
+++ b/pkgs/by-name/un/unrar-wrapper/package.nix
@@ -23,6 +23,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.setuptools
   ];
 
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
   makeWrapperArgs = [
     "--prefix"
     "PATH"
