From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.dream-html: disable for OCaml < 5.3
Date: Fri, 12 Dec 2025 20:18:08 +0000
Message-ID: <470234.patch.370f49812ee8@nixpkgs.nixlore.dev>
In-Reply-To: <470234@nixpkgs.nixlore.dev>
References: <470234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470234/commits/370f49812ee87e94240674a5f3c180427dd84138
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dream-html/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/dream-html/default.nix b/pkgs/development/ocaml-modules/dream-html/default.nix
index d46990d44847..c5bdb34013a4 100644
--- a/pkgs/development/ocaml-modules/dream-html/default.nix
+++ b/pkgs/development/ocaml-modules/dream-html/default.nix
@@ -9,6 +9,8 @@ buildDunePackage {
   pname = "dream-html";
   inherit (pure-html) src version meta;
 
+  minimalOCamlVersion = "5.3";
+
   buildInputs = [
     ppxlib
   ];
