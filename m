From: "Henrik Lievonen" <henrik.lievonen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cc-wrapper: Add a test case with a tab, a greek letter, a space and a quotation
Date: Mon, 04 May 2026 17:14:03 +0000
Message-ID: <516579.patch.1a67b4207e22@nixpkgs.nixlore.dev>
In-Reply-To: <516579@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579/commits/1a67b4207e22b1ab01d4f2b56c04f7bd0648ec51
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cc-wrapper/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
index ed3a57abd6ff..d1ab18aba3d3 100644
--- a/pkgs/test/cc-wrapper/default.nix
+++ b/pkgs/test/cc-wrapper/default.nix
@@ -235,6 +235,10 @@ stdenv.mkDerivation {
     echo "Check whether CC and LD with NIX_X_USE_RESPONSE_FILE hardcodes all required binaries..." >&2
     NIX_CC_USE_RESPONSE_FILE=1 NIX_LD_USE_RESPONSE_FILE=1 ${CC} -v
 
+    echo "Check that non-ascii characters and spaces are passed through correctly" >&2
+    # https://github.com/NixOS/nixpkgs/issues/419771
+    LC_ALL=C NIX_CC_USE_RESPONSE_FILE=1 ${CC} -E -dM - -D "FOO=aλ\"	b\" c" < /dev/null | grep "FOO aλ"'"'"	b"'"'" c" -B 2 -A 2
+
     touch $out
   '';
 
