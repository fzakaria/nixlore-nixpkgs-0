From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.lwt-exit: small cleaning
Date: Mon, 24 Nov 2025 04:12:44 +0000
Message-ID: <464458.patch.5c1dd50430ba@nixpkgs.nixlore.dev>
In-Reply-To: <464458@nixpkgs.nixlore.dev>
References: <464458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464458/commits/5c1dd50430bada7a4accc47cfab33261b3908349
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/lwt-exit/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lwt-exit/default.nix b/pkgs/development/ocaml-modules/lwt-exit/default.nix
index 44365f9d6b35..bc9288d9d152 100644
--- a/pkgs/development/ocaml-modules/lwt-exit/default.nix
+++ b/pkgs/development/ocaml-modules/lwt-exit/default.nix
@@ -6,20 +6,16 @@
   ptime,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "lwt-exit";
   version = "1.0";
   src = fetchFromGitLab {
     owner = "nomadic-labs";
-    repo = pname;
-    rev = version;
-    sha256 = "1k763bmj1asj9ijar39rh3h1d59rckmsf21h2y8966lgglsf42bd";
+    repo = "lwt-exit";
+    tag = finalAttrs.version;
+    hash = "sha256-bQniNH2PGpOQFzAIp+tkOZUW4IA5jaxkTFKrIOsa5sw=";
   };
 
-  useDune2 = true;
-
-  minimalOCamlVersion = "4.08";
-
   propagatedBuildInputs = [
     lwt
     ptime
@@ -33,4 +29,4 @@ buildDunePackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.ulrikstrid ];
   };
-}
+})
