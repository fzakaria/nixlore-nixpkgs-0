From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Mon, 23 Nov 2026 08:02:43 +0000
Message-ID: <576696.c7094976895@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#issuecomment-7094976895
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, there are other projects that also use bazel 9 and need an update for their hashes:

```patch
diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
index e5987525a26f..0bf9f27de440 100644
--- a/pkgs/by-name/pe/perf_data_converter/package.nix
+++ b/pkgs/by-name/pe/perf_data_converter/package.nix
@@ -36,7 +36,7 @@ buildBazelPackage {
   ];
 
   fetchAttrs = {
-    hash = "sha256-aiKFVuOWi9/Ex+7+2L0Sb8ac9tqqVc4zRW+fLjOHtWI=";
+    hash = "sha256-W9UGjB2EDCQYrx/sUfNTQ+G4xjU/ejekgQ25g2sWK5Y=";
   };
 
   nativeBuildInputs = [ jdk ];
diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index 49eea1bc9c70..f0d13f1498bc 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -61,7 +61,7 @@ buildBazelPackage {
     preInstall = ''
       find $bazelOut/external/abseil-cpp* -type f -name BUILD.bazel -exec sed -i -e 's/"layering_check",//g' {} \;
     '';
-    hash = "sha256-Zz/WoHofZA4zVJB6BAxljtJqg6FlvbO7NjQIvP4431Q=";
+    hash = "sha256-G/CNVTyyrlMsJJPb7dWnre13vr2T4br6uN1mPLSzD7w=";
   };
 
   nativeBuildInputs = [
```
