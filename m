From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] java-properties: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 16:37:59 +0000
Message-ID: <524094.patch.287994f163da@nixpkgs.nixlore.dev>
In-Reply-To: <524094@nixpkgs.nixlore.dev>
References: <524094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524094/commits/287994f163dadb629c2aa8e92e6c5f8068265e5a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats/java-properties/test/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats/java-properties/test/default.nix b/pkgs/pkgs-lib/formats/java-properties/test/default.nix
index 2ea787a90341..968fc40148bf 100644
--- a/pkgs/pkgs-lib/formats/java-properties/test/default.nix
+++ b/pkgs/pkgs-lib/formats/java-properties/test/default.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
     ".*\\.java"
   ];
   # On Linux, this can be C.UTF-8, but darwin + zulu requires en_US.UTF-8
-  LANG = "en_US.UTF-8";
+  env.LANG = "en_US.UTF-8";
   buildPhase = ''
     javac Main.java
   '';
