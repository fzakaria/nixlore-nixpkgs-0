From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentelemetry-collector-{builder,releases}: 0.155.0 -> 0.164.0
Date: Sat, 28 Nov 2026 19:10:37 +0000
Message-ID: <594675.patch.04a6b28b097a@nixpkgs.nixlore.dev>
In-Reply-To: <594675@nixpkgs.nixlore.dev>
References: <594675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594675/commits/04a6b28b097aa2484d851dc77d26098083c0b061
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otelcol-contrib now includes the OBI receiver. Its go.mod replaces
go.opentelemetry.io/obi with internal/obi-src, which upstream fills with
scripts/prepare-obi.sh. Run that script in the source derivation, keep the
OBI source next to go.mod, and build only the root package.

Changelog: https://github.com/open-telemetry/opentelemetry-collector-releases/releases/tag/v0.164.0

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 3066df7b17376e084eb7190eacd88a36c9e2c24c)
---
 .../misc/opentelemetry-collector/builder.nix  |  6 +--
 .../misc/opentelemetry-collector/releases.nix | 38 ++++++++++++++-----
 2 files changed, 31 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/builder.nix b/pkgs/tools/misc/opentelemetry-collector/builder.nix
index 2a608bdbbf51..b356b575354f 100644
--- a/pkgs/tools/misc/opentelemetry-collector/builder.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/builder.nix
@@ -7,17 +7,17 @@ buildGoModule rec {
   pname = "ocb";
   # Also update `pkgs/tools/misc/opentelemetry-collector/releases.nix`
   # whenever this version changes.
-  version = "0.155.0";
+  version = "0.164.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-collector";
     rev = "cmd/builder/v${version}";
-    hash = "sha256-EG//ddcXolvILucKYWZSoeqgFCE7u3/h8v/oX3pzafk=";
+    hash = "sha256-6dx9l9Jedi9JmETZ2bxALqd8dwEwzExYycNM1gAAwL4=";
   };
 
   sourceRoot = "${src.name}/cmd/builder";
-  vendorHash = "sha256-SeLEg/xwSEr3uPZbjlLFny+OpfovcmKVD6BxCgoosz8=";
+  vendorHash = "sha256-Bxec/udkDVK0MxUosHFMZp1sP+i1tzVsGKJ6TxzKk10=";
 
   env.CGO_ENABLED = 0;
   ldflags = [
diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
index 00d246ed7444..84bdc4e83f14 100644
--- a/pkgs/tools/misc/opentelemetry-collector/releases.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/releases.nix
@@ -8,6 +8,7 @@
   go,
   git,
   cacert,
+  curl,
   stdenv,
 }:
 let
@@ -15,14 +16,14 @@ let
   builder = "${opentelemetry-collector-builder}/bin/ocb";
 
   # Keep the version in sync with the builder.
-  version = "0.155.0";
+  version = "0.164.0";
 
   # This is a weird meta-repo where all the open-telemetry collectors are.
   releasesSrc = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-collector-releases";
     rev = "v${version}";
-    hash = "sha256-w4J5Q7cztSQyjqHH5L0blDUiFO6+fK4/dLoQT+ftUSE=";
+    hash = "sha256-bkWU3J8P56Q9WHEVXOO24mpkVXIP6LrTtj/Isgi5g38=";
   };
 
   # Then from this src, we use the tool to generate some go code, including
@@ -42,6 +43,7 @@ let
 
       nativeBuildInputs = [
         cacert
+        curl
         git
         go
       ];
@@ -51,6 +53,8 @@ let
       outputHash = hash;
       outputHashMode = "recursive";
       outputHashAlgo = if hash == "" then "sha256" else null;
+      # A fixed-output path must not reference the store; obi-src has scripts.
+      dontPatchShebangs = true;
 
       patchPhase = ''
         patchShebangs .
@@ -62,6 +66,10 @@ let
       '';
 
       buildPhase = ''
+        # Fetches the OBI source that otelcol-contrib replaces into internal/obi-src;
+        # a no-op for the other distributions.
+        ./scripts/prepare-obi.sh ${name}
+
         # Only generate the go code, skip compilation
         ./scripts/build.sh -d ${name} -b ${builder} -s true
       '';
@@ -69,6 +77,13 @@ let
       installPhase = ''
         mv ./distributions/${name}/_build $out
 
+        # go.mod replaces the OBI module with ../../../internal/obi-src, which is
+        # outside $out. Keep a copy next to go.mod and point the replace at it.
+        if [ -d internal/obi-src ]; then
+          cp -r internal/obi-src $out/obi-src
+          (cd $out && go mod edit -replace go.opentelemetry.io/obi=./obi-src)
+        fi
+
         # Make it reproducible
         rm $out/build.log
       '';
@@ -94,6 +109,9 @@ let
 
         inherit proxyVendor vendorHash;
 
+        # The collector is the root package; obi-src holds a replaced module.
+        subPackages = [ "." ];
+
         nativeBuildInputs = [ installShellFiles ];
 
         # upstream strongly recommends disabling CGO
@@ -152,26 +170,26 @@ in
 lib.recurseIntoAttrs {
   otelcol = mkDistribution {
     name = "otelcol";
-    sourceHash = "sha256-JY/jg5SeZ90lVLo+t6MuxZAMZ5IpNwEQEz9kC2uYc+8=";
-    vendorHash = "sha256-tEA2wCtk2Pm7YJem5jOB/1Iz7K1jKKl/N9VKSumC+WA=";
+    sourceHash = "sha256-QL5omiqdiYi7BTim0T7cTWk1hGuvH+99QrSYKnhrMnM=";
+    vendorHash = "sha256-q9bOIrX5jld79WrHCWcyHpwN4wukPest+tjpydkOr5E=";
   };
 
   otelcol-contrib = mkDistribution {
     name = "otelcol-contrib";
-    sourceHash = "sha256-ANIyUa0bibTYRWC1RZbvYFitaEkmLOiubQxFfmzj4kQ=";
-    vendorHash = "sha256-dPaDmhO4XASQ1y3NyetxnJuTr+pIDwF/rwrN5QkBBCA=";
+    sourceHash = "sha256-pN4pIx8oE7ZDLm/Zx9kWJv7Alcvj3fUTt4gaiw6B1To=";
+    vendorHash = "sha256-sbVebT6TODLIEm/SiCIFgfjZNtFKqunPSH3ByPW9/zY=";
     proxyVendor = true; # hash mismatch between linux and darwin
   };
 
   otelcol-k8s = mkDistribution {
     name = "otelcol-k8s";
-    sourceHash = "sha256-cZ+ok52ceYkQE9bG+FFTFYONUQfsC8kbJk5SLZ8IIYU=";
-    vendorHash = "sha256-qwlZr0LoXZWf72flpORf19PAkHdITY8bxJGkacG2j+A=";
+    sourceHash = "sha256-vvJLMSb8Jf+wMZ5hTRgSqxfapM2zs1UN68QNHnr5zaM=";
+    vendorHash = "sha256-tBV8hRbBJVVfzH9kujr+xUV/bSdog9ix4+MOOYKEBvA=";
   };
 
   otelcol-otlp = mkDistribution {
     name = "otelcol-otlp";
-    sourceHash = "sha256-W1QHjHMn6xWVN08FpJi2YcKzkpxTPbq9MYIbdQxVHHY=";
-    vendorHash = "sha256-gX1D+RPCwcp9UMpzAzEYHDsBrn2KdfN/4RxcgKHViYQ=";
+    sourceHash = "sha256-pgJaFQ23G0WVm9KbZ6qC/2VBz699cy6TACIq7UYw3b4=";
+    vendorHash = "sha256-jxCLq3aXxIcUJ8tywl7V1ocHeNyhLLTqfOGaz6JEfh8=";
   };
 }
