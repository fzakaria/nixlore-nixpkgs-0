From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] llama-swap: clean up outputs
Date: Thu, 03 Sep 2026 16:02:42 +0000
Message-ID: <559567.patch.000ea66ca51c@nixpkgs.nixlore.dev>
In-Reply-To: <559567@nixpkgs.nixlore.dev>
References: <559567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559567/commits/000ea66ca51c286a0ee5ac7ee2457859f8204960
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-swap/package.nix | 41 ++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index b77befa28d4c..23b1ed9c097c 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -25,7 +25,10 @@ buildGo127Module (finalAttrs: {
 
   outputs = [
     "out"
+    "kubeswap"
     "wol" # wake on lan proxy
+    "vllm_wrapper" # helper for using `vllm` with `--enable-sleep-mode`
+    "utils"
   ];
 
   src = fetchFromGitHub {
@@ -88,8 +91,10 @@ buildGo127Module (finalAttrs: {
     "misc/process-cmd-test"
     # benchmark/regression testing tool
     "misc/benchmark-chatcompletion"
+    # testing tool for the performance monitoring code
+    "cmd/monitor-test"
   ]
-  ++ lib.optionals (!canExecute) [
+  ++ lib.optionals finalAttrs.doCheck [
     # some tests expect to execute `simple-something`; if it can't be executed
     # it's unneeded
     "misc/simple-responder"
@@ -126,14 +131,44 @@ buildGo127Module (finalAttrs: {
     mkdir build
     ln -s "$GOPATH/bin/simple-responder" "./build/simple-responder_''${GOOS}_''${GOARCH}"
   '';
+  # doesn't need to be cleaned up outside of the check path as we don't build it
+  # due to `excludedPackages`
   postCheck = ''
     rm "$GOPATH/bin/simple-responder"
   '';
 
-  postInstall = ''
+  # project regularly adds small utility binaries
+  # this `installPhase` means we need to sort them
+  # into outputs or skip building them
+  installPhase = ''
+    runHook preInstall
+
     install -Dm444 -t "$out/share/llama-swap" config.example.yaml
+
+    mkdir -p "$out/bin"
+    mv "$GOPATH/bin/llama-swap" "$out/bin/"
+
+    mkdir -p "$kubeswap/bin"
+    mv "$GOPATH/bin/kubeswap" "$kubeswap/bin/"
+
     mkdir -p "$wol/bin"
-    mv "$out/bin/wol-proxy" "$wol/bin/"
+    mv "$GOPATH/bin/wol-proxy" "$wol/bin/"
+
+    mkdir -p "$vllm_wrapper/bin"
+    mv "$GOPATH/bin/vllm-wrapper" "$vllm_wrapper/bin/"
+
+    mkdir -p "$utils/bin"
+    mv "$GOPATH/bin/"{fake-model,test-concurrency} "$utils/bin/"
+
+    # log if we don't handle a new executable
+    EXECUTABLES=$(find "$GOPATH/bin" -maxdepth 1 -type f -executable -print -quit)
+    if [ -n "$EXECUTABLES" ]; then
+      echo "Error: Directory '$GOPATH/bin' still contains executables." >&2
+      echo "  $EXECUTABLES" >&2
+      exit 1
+    fi
+
+    runHook postInstall
   '';
 
   doInstallCheck = true;
