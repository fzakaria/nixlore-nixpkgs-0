From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.gendarme: init at 0.3
Date: Tue, 14 Oct 2025 05:20:03 +0000
Message-ID: <451870.patch.a57dccaf8206@nixpkgs.nixlore.dev>
In-Reply-To: <451870@nixpkgs.nixlore.dev>
References: <451870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451870/commits/a57dccaf8206a10da5578ac75d85669ead787577
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/bensmrs/gendarme

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ocaml-modules/gendarme/default.nix        | 27 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/gendarme/default.nix

diff --git a/pkgs/development/ocaml-modules/gendarme/default.nix b/pkgs/development/ocaml-modules/gendarme/default.nix
new file mode 100644
index 000000000000..ae5345407847
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+}:
+
+buildDunePackage rec {
+  pname = "gendarme";
+  version = "0.3";
+
+  minimalOCamlVersion = "4.08";
+
+  src = fetchFromGitHub {
+    owner = "bensmrs";
+    repo = "gendarme";
+    tag = version;
+    hash = "sha256-GWWAbYevd74YYRpyUjEI4rtzuXGZPp4Wa4uUqD6D7l8=";
+  };
+
+  meta = {
+    description = "Marshalling library for OCaml";
+    homepage = "https://github.com/bensmrs/gendarme";
+    changelog = "https://github.com/bensmrs/gendarme/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b67b7bd0b607..2d95d397f2a4 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -677,6 +677,8 @@ let
 
         gen_js_api = callPackage ../development/ocaml-modules/gen_js_api { };
 
+        gendarme = callPackage ../development/ocaml-modules/gendarme { };
+
         genspio = callPackage ../development/ocaml-modules/genspio { };
 
         get-activity = callPackage ../development/ocaml-modules/get-activity { };
