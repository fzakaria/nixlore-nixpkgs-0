From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-jobkit: disable flaky test
Date: Thu, 31 Jul 2025 18:38:03 +0000
Message-ID: <429917.patch.9b49f53b5d2a@nixpkgs.nixlore.dev>
In-Reply-To: <429917@nixpkgs.nixlore.dev>
References: <429917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429917/commits/9b49f53b5d2a76921514487e7b3983be30e61c0d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-jobkit/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/docling-jobkit/default.nix b/pkgs/development/python-modules/docling-jobkit/default.nix
index 348b073ee35f..c9e6e82b2dec 100644
--- a/pkgs/development/python-modules/docling-jobkit/default.nix
+++ b/pkgs/development/python-modules/docling-jobkit/default.nix
@@ -95,6 +95,10 @@ buildPythonPackage rec {
     "test_convert_url"
     "test_convert_file"
     "test_convert_warmup"
+
+    # Flaky due to comparison with magic object
+    # https://github.com/docling-project/docling-jobkit/issues/45
+    "test_options_validator"
   ];
 
   meta = {
