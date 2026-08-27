From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.hierarchy-builder: fix old versions
Date: Thu, 27 Aug 2026 08:03:06 +0000
Message-ID: <556950.patch.be5f3b19a063@nixpkgs.nixlore.dev>
In-Reply-To: <556950@nixpkgs.nixlore.dev>
References: <556950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556950/commits/be5f3b19a063ed4be921f50ba2162901475f1453
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/hierarchy-builder/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/rocq-modules/hierarchy-builder/default.nix b/pkgs/development/rocq-modules/hierarchy-builder/default.nix
index 3ed67fea6b91..5e0a438b07e4 100644
--- a/pkgs/development/rocq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/rocq-modules/hierarchy-builder/default.nix
@@ -66,6 +66,9 @@ let
     lib.optionalAttrs (lib.versions.isGe "1.2.0" o.version || o.version == "dev") {
       buildPhase = "make build";
     }
+    // (lib.optionalAttrs (lib.versions.range "1.1" "1.6" o.version) {
+      nativeBuildInputs = [ rocq-core.ocamlPackages.ocaml ] ++ o.nativeBuildInputs;
+    })
     // (
       if lib.versions.range "1.1.0" "1.9.1" o.version then
         { installFlags = [ "DESTDIR=$(out)" ] ++ o.installFlags; }
