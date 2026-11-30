From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.VSTlib: init at 2.15.1
Date: Mon, 30 Nov 2026 16:08:32 +0000
Message-ID: <595641.patch.6d5dfafbd240@nixpkgs.nixlore.dev>
In-Reply-To: <595641@nixpkgs.nixlore.dev>
References: <595641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595641/commits/6d5dfafbd24028af3a00895406aaddbcb2ff5c50
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the dedicated upstream VSTlib release and install its proofs, C
sources, and headers. Enable it where VST and VCFloat both use
CompCert 3.18.
---
 .../rocq-modules/VSTlib/default.nix           | 39 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/rocq-modules/VSTlib/default.nix

diff --git a/pkgs/development/rocq-modules/VSTlib/default.nix b/pkgs/development/rocq-modules/VSTlib/default.nix
new file mode 100644
index 000000000000..94c19ebdea5b
--- /dev/null
+++ b/pkgs/development/rocq-modules/VSTlib/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  mkCoqDerivation,
+  coq,
+  compcert,
+  VST,
+  vcfloat,
+  version ? null,
+}:
+
+mkCoqDerivation {
+  pname = "VSTlib";
+  owner = "PrincetonUniversity";
+  repo = "VST";
+  inherit version;
+  defaultVersion = if lib.versions.range "9.1" "9.2" coq.coq-version then "2.15.1" else null;
+  release."2.15.1".hash = "sha256-y7WYrbDE0z8IPP5ypBCPpWy4szsyo7ZKt7gFftjVa5E=";
+  releaseRev = v: "lib-${v}";
+
+  nativeBuildInputs = [ compcert ];
+  propagatedBuildInputs = [
+    VST
+    vcfloat
+  ];
+
+  postUnpack = ''
+    sourceRoot+=/lib
+  '';
+  buildFlags = [ "proof-only" ];
+
+  meta = {
+    description = "Verified C library components for the Verified Software Toolchain";
+    homepage = "https://github.com/PrincetonUniversity/VST/tree/master/lib";
+    license = lib.licenses.bsd2;
+    inherit (compcert.meta) platforms;
+    badPlatforms = [ lib.systems.inspect.patterns.is32bit ];
+    maintainers = [ lib.maintainers.remix7531 ];
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 58960b0bd4cc..f6c5318c8bc4 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -282,6 +282,7 @@ let
         })
       );
       vst-ora = callPackage ../development/rocq-modules/vst-ora { };
+      VSTlib = callPackage ../development/rocq-modules/VSTlib { };
       wasmcert = callPackage ../development/rocq-modules/wasmcert { };
       waterproof = callPackage ../development/rocq-modules/waterproof { };
       zorns-lemma = callPackage ../development/rocq-modules/zorns-lemma { };
