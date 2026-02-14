From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnx-asr: init at 0.10.2
Date: Sat, 14 Feb 2026 12:26:53 +0000
Message-ID: <490362.rc2807442757@nixpkgs.nixlore.dev>
In-Reply-To: <490362.rc2807439833@nixpkgs.nixlore.dev>
References: <490362@nixpkgs.nixlore.dev> <490362.rc2807439833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490362#discussion_r2807442757
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx-asr/default.nix b/pkgs/development/python-modules/onnx-asr/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  hatchling,
> +  hatch-vcs,
> +
> +  # build-time deps for the custom hatch build hook that generates
> +  # ONNX preprocessor models (listed in pyproject.toml [dependency-groups] build)
> +  numpy,
> +  onnx,
> +  onnxscript,

You are right that this seems weird at first glance, but you are wrong:
https://github.com/user-attachments/assets/e071d0db-037f-4f8d-964e-859dc8ecbe9a
Here is the command if you want to try yourself:
`nix build --impure --expr '(import ../../../.. { config = { }; }).python313Packages.callPackage ./default.nix { }'`

I suppose `callPackage` automatically used the correct python package: https://search.nixos.org/packages?type=packages&channel=unstable&query=onnxscript
And this behavior is leveraged in the `transformers` python package so it's nothing weird.

This is not an average AI slop PR that underwent 0 testing. As I said, this package was tested in a running instance of `wyoming-piper-whisper` that was temporarily used in my own home-assistant setup so it means that I did build it somehow:
```diff
diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
index 47447bc6bccd..3f633dda5dcb 100644
--- a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
+++ b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wyoming-faster-whisper";
-  version = "2.5.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "wyoming-faster-whisper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MKB6gZdGdAYoNK8SRiDHG8xtMZ5mXdaSn+bH4T6o/K4=";
+    hash = "sha256-A/BexMFdlA1KWbT9zMt6OpU+RamEsS4+VNR5VeVEiEg=";
   };
 
   build-system = with python3Packages; [
@@ -28,6 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     faster-whisper
     wyoming
+    onnx-asr
   ];
 
   optional-dependencies = {
```
