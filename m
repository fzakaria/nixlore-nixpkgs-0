From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.ConCert: init at 1.0.0
Date: Wed, 11 Mar 2026 15:57:09 +0000
Message-ID: <498919.patch.e9660216f723@nixpkgs.nixlore.dev>
In-Reply-To: <498919@nixpkgs.nixlore.dev>
References: <498919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498919/commits/e9660216f723768a8ad2f9082d895b77e9ba50c4
X-GitHub-Login: 4ever2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/ConCert/default.nix           | 53 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/coq-modules/ConCert/default.nix

diff --git a/pkgs/development/coq-modules/ConCert/default.nix b/pkgs/development/coq-modules/ConCert/default.nix
new file mode 100644
index 000000000000..147de4850513
--- /dev/null
+++ b/pkgs/development/coq-modules/ConCert/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  mkCoqDerivation,
+  which,
+  coq,
+  metarocq,
+  bignums,
+  QuickChick,
+  stdpp,
+  TypedExtraction,
+  version ? null,
+}:
+
+with lib;
+mkCoqDerivation {
+  pname = "ConCert";
+  repo = "ConCert";
+  owner = "AU-COBRA";
+  domain = "github.com";
+
+  inherit version;
+  defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
+
+    lib.switch coq.coq-version [
+      (case "9.1" "1.0.0")
+    ] null;
+  release."1.0.0".sha256 = "sha256-R+kWOZtR7T2LVQnHmLGDmGpLO0S76fPRWJpsO9nWqLE=";
+  releaseRev = v: "v${v}";
+
+  propagatedBuildInputs = [
+    coq.ocamlPackages.findlib
+    metarocq
+    bignums
+    QuickChick
+    stdpp
+    TypedExtraction
+  ];
+
+  postPatch = "patchShebangs ./extraction/process-extraction-examples.sh";
+
+  buildPhase = ''
+    make core
+  '';
+
+  meta = {
+    description = "A framework for smart contract verification in Rocq";
+    maintainers = with maintainers; [ _4ever2 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index f9464c39fae8..e80b493386e9 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -87,6 +87,7 @@ let
           ;
         ocamlPackages = ocamlPackages_4_14;
       };
+      ConCert = callPackage ../development/coq-modules/ConCert { };
       coq-bits = callPackage ../development/coq-modules/coq-bits { };
       coq-elpi = callPackage ../development/coq-modules/coq-elpi { };
       coq-hammer = callPackage ../development/coq-modules/coq-hammer { };
