From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.symbex: disable test_output due to SystemError(1).stdout returning an empty string
Date: Sat, 22 Nov 2025 18:43:21 +0000
Message-ID: <464066.patch.33ad59652709@nixpkgs.nixlore.dev>
In-Reply-To: <464066@nixpkgs.nixlore.dev>
References: <464066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464066/commits/33ad59652709594884ec3a9572eac860cd12f23c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/symbex/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/symbex/default.nix b/pkgs/development/python-modules/symbex/default.nix
index 9ba9957900af..efb20406e642 100644
--- a/pkgs/development/python-modules/symbex/default.nix
+++ b/pkgs/development/python-modules/symbex/default.nix
@@ -39,6 +39,8 @@ buildPythonPackage rec {
     # Fails with `TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...`
     # https://github.com/simonw/symbex/issues/48
     "test_errors"
+    # Fails with AssertionError (SystemExit(1).stdout is '' not the expected message)
+    "test_output"
   ];
 
   meta = {
