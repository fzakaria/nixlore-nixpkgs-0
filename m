From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replaceVarsWith: Allow using pname + version
Date: Thu, 23 Jul 2026 20:16:23 +0000
Message-ID: <545009.patch.ea676ee75644@nixpkgs.nixlore.dev>
In-Reply-To: <545009@nixpkgs.nixlore.dev>
References: <545009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545009/commits/ea676ee75644d9c4e5f39ab92616779c6c6ace88
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/replace-vars/replace-vars-with.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
index abbb9a1cc1a0..d4e126157c7f 100644
--- a/pkgs/build-support/replace-vars/replace-vars-with.nix
+++ b/pkgs/build-support/replace-vars/replace-vars-with.nix
@@ -122,7 +122,8 @@ in
 
 stdenvNoCC.mkDerivation (
   {
-    name = baseNameOf src;
+    name =
+      if (attrs ? pname && attrs ? version) then "${attrs.pname}-${attrs.version}" else baseNameOf src;
   }
   // optionalAttrs
   // forcedAttrs
