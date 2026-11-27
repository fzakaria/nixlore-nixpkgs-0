From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fracjson: 1.0.1 -> 1.1.0
Date: Fri, 27 Nov 2026 23:01:50 +0000
Message-ID: <594371.patch.63dd289fb56a@nixpkgs.nixlore.dev>
In-Reply-To: <594371@nixpkgs.nixlore.dev>
References: <594371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594371/commits/63dd289fb56a89473787f8cceb23cd9467f384e8
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fracjson/deps.json   | 37 ++++++++++++++++------------
 pkgs/by-name/fr/fracjson/package.nix | 13 +++++++---
 2 files changed, 30 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/fr/fracjson/deps.json b/pkgs/by-name/fr/fracjson/deps.json
index 1f4890fe56da..6c0986b462bd 100644
--- a/pkgs/by-name/fr/fracjson/deps.json
+++ b/pkgs/by-name/fr/fracjson/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "6.0.0",
-    "hash": "sha256-49+H/iFwp+AfCICvWcqo9us4CzxApPKC37Q5Eqrw+JU="
+    "version": "10.0.10",
+    "hash": "sha256-5r0eu7pUUm+BaxoDeJ3FnL/J/z3WzoNKRbSATY8QOUI="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -16,43 +16,48 @@
   },
   {
     "pname": "System.Buffers",
-    "version": "4.5.1",
-    "hash": "sha256-wws90sfi9M7kuCPWkv1CEYMJtCqx9QB/kj0ymlsNaxI="
+    "version": "4.6.1",
+    "hash": "sha256-sARR6R0Bb77Aka0eNh86cBXh2R1AR/fkinRFWypnPXk="
   },
   {
     "pname": "System.CommandLine",
     "version": "2.0.2",
     "hash": "sha256-PK3wKHjY8FHkPV75Z4ouxKU67WcuVSiMFjAkBs+iSAo="
   },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "10.0.10",
+    "hash": "sha256-5zgRyEXDa3tdoLJfT9tXMwDGkf2fRdVpj4QD3hNs+I4="
+  },
   {
     "pname": "System.Memory",
-    "version": "4.5.4",
-    "hash": "sha256-3sCEfzO4gj5CYGctl9ZXQRRhwAraMQfse7yzKoRe65E="
+    "version": "4.6.3",
+    "hash": "sha256-JgeK63WMmumF6L+FH5cwJgYdpqXrSDcgTQwtIgTHKVU="
   },
   {
     "pname": "System.Numerics.Vectors",
-    "version": "4.5.0",
-    "hash": "sha256-qdSTIFgf2htPS+YhLGjAGiLN8igCYJnCCo6r78+Q+c8="
+    "version": "4.6.1",
+    "hash": "sha256-K8UAqG3LAvIDLW2Hf54tbp5KeQgOVyObQZhnnUAx8sc="
   },
   {
     "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "6.0.0",
-    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
+    "version": "6.1.2",
+    "hash": "sha256-X2p/U680Zfkr622oc+vg5JYgbDEzE7mLre5DVaayWTc="
   },
   {
     "pname": "System.Text.Encodings.Web",
-    "version": "6.0.0",
-    "hash": "sha256-UemDHGFoQIG7ObQwRluhVf6AgtQikfHEoPLC6gbFyRo="
+    "version": "10.0.10",
+    "hash": "sha256-9pXOjNDFcHTbyGHL6Rro/saYm7jxSgOjlUJ+aLBQegM="
   },
   {
     "pname": "System.Text.Json",
-    "version": "6.0.10",
-    "hash": "sha256-UijYh0dxFjFinMPSTJob96oaRkNm+Wsa+7Ffg6mRnsc="
+    "version": "10.0.10",
+    "hash": "sha256-vlC76Dp0+NY2DC6O5vFm6b9loGJfg/tghOJfKS6i778="
   },
   {
     "pname": "System.Threading.Tasks.Extensions",
-    "version": "4.5.4",
-    "hash": "sha256-owSpY8wHlsUXn5xrfYAiu847L6fAKethlvYx97Ri1ng="
+    "version": "4.6.3",
+    "hash": "sha256-GrySx1F6Ah6tfnnQt/PHC+dbzg+sfP47OOFX0yJF/xo="
   },
   {
     "pname": "Wcwidth",
diff --git a/pkgs/by-name/fr/fracjson/package.nix b/pkgs/by-name/fr/fracjson/package.nix
index 178660b91114..922295c9ebfc 100644
--- a/pkgs/by-name/fr/fracjson/package.nix
+++ b/pkgs/by-name/fr/fracjson/package.nix
@@ -6,19 +6,24 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "fracjson";
-  version = "1.0.1";
+  version = "1.1.0";
   src = fetchFromGitHub {
     owner = "j-brooke";
     repo = "FracturedJson";
     tag = "cli-v${finalAttrs.version}";
-    sha256 = "sha256-JdCDL6kTGUT2bgKLXw9aHThuSNxeSOtFm2besvFw814=";
+    sha256 = "sha256-NV2IgupvCl1Q3C9T37ZjiE5/6Y4zRHLF1367cUseI8k=";
   };
 
+  patchPhase = ''
+    substituteInPlace Cli/Cli.csproj \
+    --replace-fail '<TargetFramework>net8.0</' '<TargetFramework>net11.0</'
+  '';
+
   projectFile = "Cli/Cli.csproj";
   nugetDeps = ./deps.json;
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
+  dotnet-runtime = dotnetCorePackages.runtime_11_0;
 
   # Compression in single-file bundles requires self-contained builds;
   # override the .csproj setting for framework-dependent Nix packaging.
