From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: fix hardcoded bwrap path on NixOS
Date: Tue, 31 Mar 2026 16:42:28 +0000
Message-ID: <505210.rc3017066891@nixpkgs.nixlore.dev>
In-Reply-To: <505210.rc3014494615@nixpkgs.nixlore.dev>
References: <505210@nixpkgs.nixlore.dev> <505210.rc3014494615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505210#discussion_r3017066891
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -66,6 +67,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      );
>    };
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace $(grep -rlF "/usr/bin/bwrap" .) \

@delafthi It is worth noting that v0.118.0 will not actually fix this issue, it will just require a fix that is different from the one in this PR. Here is the warning message Codex v0.116.0 gives currently (e.g. on commit 15c6719d8c604779cf59e03c245ea61d3d7ab69b):
```
⚠ Codex could not find system bubblewrap at /usr/bin/bwrap. Please install bubblewrap with your package manager. Codex will use the vendored bubblewrap in the meantime.
```
And here is the warning message Codex v0.118.0-alpha.5 gives (e.g. by patching the version and hashes on commit d0fdf1dd827e30689da4eb7cac07f2ff7f84ae31):

Expand to see the full patch.
```diff
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index d98028c7c9e0..f14a437b57e4 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -23,18 +23,18 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.117.0";
+  version = "0.118.0-alpha.5";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     tag = "rust-v${finalAttrs.version}";
-    hash = "sha256-Ezd8KaEMVeJPKC74CSPhecPLZghm0v6JkQTCPhr/2nY=";
+    hash = "sha256-swWa6R0bqbaq4DtKZRqIQXFWfWhYMX6HuKuAVshlOvM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-YbE6SQn8zWQUfSpEO2IynXzJhLl+AHc6sfh7E6PxYJk=";
+  cargoHash = "sha256-7rexlmc79eUkwcqTa8rN3GFDy1dWs+0h/SUllZqAcpM=";
 
   nativeBuildInputs = [
     clang
```
```
⚠ Codex could not find system bubblewrap on PATH. Please install bubblewrap with your package manager. Codex will use the vendored bubblewrap in the meantime.
```
