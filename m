From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codespell: ignore tests that broke with the aspellDicts.en update to 2026.02.25-0
Date: Tue, 03 Mar 2026 10:08:45 +0000
Message-ID: <496165.patch.ae5ba6bba5eb@nixpkgs.nixlore.dev>
In-Reply-To: <496165@nixpkgs.nixlore.dev>
References: <496165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496165/commits/ae5ba6bba5eb9bed6b1afc43024c5c310a57c54c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codespell/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/codespell/package.nix b/pkgs/by-name/co/codespell/package.nix
index 59a9f7eaf3ff..10b0b1275027 100644
--- a/pkgs/by-name/co/codespell/package.nix
+++ b/pkgs/by-name/co/codespell/package.nix
@@ -36,6 +36,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   disabledTests = [
     # tries to run not fully installed script
     "test_basic"
+    # checks if specific words are in the dicts or not, but they changed with dictionary updates
+    "test_dictionary_formatting"
   ];
 
   pythonImportsCheck = [ "codespell_lib" ];
