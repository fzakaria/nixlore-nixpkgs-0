From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: throw instead of warn for invalid fromHexString input
Date: Wed, 28 Oct 2026 20:23:34 +0000
Message-ID: <580221.patch.c2160af1a563@nixpkgs.nixlore.dev>
In-Reply-To: <580221@nixpkgs.nixlore.dev>
References: <580221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580221/commits/c2160af1a5632805c787c177715ca52d5a697e99
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

continues: #434218
---
 lib/trivial.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index f333440ee384..9896415ee3a0 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1239,14 +1239,7 @@ in
     if match != null then
       (fromTOML "v=0x${builtins.elemAt match 1}").v
     else
-      # TODO: Turn this into a `throw` in 26.05.
-      assert lib.warn "fromHexString: ${
-        lib.generators.toPretty { } str
-      } is not a valid input and will be rejected in 26.05" true;
-      let
-        noPrefix = lib.strings.removePrefix "0x" (lib.strings.toLower str);
-      in
-      (fromTOML "v=0x${noPrefix}").v;
+      throw "fromHexString: ${lib.generators.toPretty { } str} is not a valid input";
 
   /**
     Convert the given positive integer to a string of its hexadecimal
