From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.stog: fix darwin build
Date: Sun, 29 Nov 2026 17:18:53 +0000
Message-ID: <595138.patch.f138a954808a@nixpkgs.nixlore.dev>
In-Reply-To: <595138@nixpkgs.nixlore.dev>
References: <595138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595138/commits/f138a954808ae89beaebde24a5d55eed44ddbfbc
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stog/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/stog/default.nix b/pkgs/applications/misc/stog/default.nix
index bf36ef2e8012..ff910377b856 100644
--- a/pkgs/applications/misc/stog/default.nix
+++ b/pkgs/applications/misc/stog/default.nix
@@ -1,5 +1,8 @@
 {
   lib,
+  stdenv,
+  darwin,
+  writeShellScriptBin,
   buildDunePackage,
   fetchFromGitLab,
   fmt,
@@ -32,7 +35,14 @@ buildDunePackage rec {
     hash = "sha256-seaVco5AoOxjEuw8zYsrA25vcyo1Un3eUJUU9FT57WU=";
   };
 
-  nativeBuildInputs = [ menhir ];
+  nativeBuildInputs = [
+    menhir
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+    # sigtool rejects bytecode scripts (stog.byte) during `dune install`
+    (writeShellScriptBin "codesign" "exit 0")
+  ];
   buildInputs = [
     lwt_ppx
     ocf_ppx
