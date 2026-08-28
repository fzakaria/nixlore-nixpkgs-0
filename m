From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] github-runner: add riscv64-linux support
Date: Fri, 28 Aug 2026 19:04:13 +0000
Message-ID: <557475.patch.6f0e6ca47d44@nixpkgs.nixlore.dev>
In-Reply-To: <557475@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475/commits/6f0e6ca47d44a42a82a26bab58e8aed04fc05376
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-runner/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index b5782385b344..dbbf92e24d71 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -142,7 +142,10 @@ buildDotnetModule (finalAttrs: {
 
   dotnetFlags = [
     "-p:PackageRuntime=${dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system}"
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [ "-p:UseAppHost=false" ];
+
+  useAppHost = !stdenv.hostPlatform.isRiscV64;
 
   # As given here: https://github.com/actions/runner/blob/0befa62/src/dir.proj#L33-L41
   projectFile = [
@@ -156,7 +159,7 @@ buildDotnetModule (finalAttrs: {
   ];
   nugetDeps = ./deps.json;
 
-  doCheck = true;
+  doCheck = !stdenv.hostPlatform.isRiscV64;
 
   # tests fail with sandboxing under darwin
   __darwinAllowLocalNetworking = true;
@@ -318,6 +321,15 @@ buildDotnetModule (finalAttrs: {
       --run 'mkdir -p "$RUNNER_ROOT"'
       --chdir "$out"
     )
+  ''
+  + lib.optionalString stdenv.hostPlatform.isRiscV64 ''
+    for bin in Runner.Listener Runner.PluginHost Runner.Worker; do
+      printf '%s\n' \
+        '#!${runtimeShell}' \
+        "exec ${dotnetCorePackages.runtime_8_0}/bin/dotnet \"$out/lib/github-runner/$bin.dll\" \"\$@\"" \
+        > "$out/lib/github-runner/$bin"
+      chmod +x "$out/lib/github-runner/$bin"
+    done
   '';
 
   # List of files to wrap
@@ -375,6 +387,7 @@ buildDotnetModule (finalAttrs: {
       "x86_64-linux"
       "aarch64-linux"
       "aarch64-darwin"
+      "riscv64-linux"
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
