From: "canta-9142" <work@floating-gate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: fix binman template compilation with dtc 1.8
Date: Thu, 01 Oct 2026 14:57:02 +0000
Message-ID: <569052.patch.1d38fa8d2f1c@nixpkgs.nixlore.dev>
In-Reply-To: <569052@nixpkgs.nixlore.dev>
References: <569052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569052/commits/1d38fa8d2f1c79689f54973f0c37599fabf47654
X-GitHub-Login: canta-9142
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/misc/uboot/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index ae9dcb727dd4..baf2ca3aefb0 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -89,6 +89,10 @@ let
           for f in scripts/Makefile.lib dts/upstream/Makefile; do
             substituteInPlace "$f" --replace-fail -Wno-graph_child_address ""
           done
+          # Binman uses @-prefixed template nodes, rejected by dtc 1.8.
+          substituteInPlace scripts/Makefile.lib \
+            --replace-fail 'DTC_FLAGS += -Wno-interrupt_provider' \
+              'DTC_FLAGS += -Wno-interrupt_provider -Eno-node_name_not_empty'
         '';
 
         nativeBuildInputs = [
