From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: fix tokenizers override
Date: Mon, 07 Sep 2026 07:16:03 +0000
Message-ID: <560790.patch.117901b92c77@nixpkgs.nixlore.dev>
In-Reply-To: <560790@nixpkgs.nixlore.dev>
References: <560790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560790/commits/117901b92c77b9ba77f7fcfd0daea6077623bed7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index e41e15179fd0..f395c2a74eb1 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -58,6 +58,20 @@ let
         {
           inherit version src sourceRoot;
 
+          # Account for divergences with the main `tokenizers` derivation:
+          postPatch = "";
+          disabledTests = [
+            # PermissionError: [Errno 13] Permission denied: 'tests/data/small.txt'
+            "TestUnigram"
+
+            # huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to
+            # locate the file on the Hub and we cannot find the requested files in the local cache.
+            # Please check your connection and try again or make sure your Internet connection is on.
+            "TestAsyncTokenizer"
+            "TestTokenizer"
+            "TestTrainFromIterators"
+          ];
+
           cargoDeps = rustPlatform.fetchCargoVendor {
             inherit (oldAttrs) pname;
             inherit version src sourceRoot;
