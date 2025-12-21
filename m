From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.jaxlib: format prefetch script
Date: Sun, 21 Dec 2025 10:06:11 +0000
Message-ID: <472927.patch.6933478ba61f@nixpkgs.nixlore.dev>
In-Reply-To: <472927@nixpkgs.nixlore.dev>
References: <472927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472927/commits/6933478ba61f551b1ee0d08013b81fbfc2240ce3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaxlib/prefetch.sh         | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/jaxlib/prefetch.sh b/pkgs/development/python-modules/jaxlib/prefetch.sh
index 269d7823c78a..d27513a46eb2 100755
--- a/pkgs/development/python-modules/jaxlib/prefetch.sh
+++ b/pkgs/development/python-modules/jaxlib/prefetch.sh
@@ -2,22 +2,22 @@
 #! nix-shell -i sh -p jq
 
 prefetch() {
-    expr="(import <nixpkgs> { system = \"$2\"; config.cudaSupport = true; }).python$1.pkgs.$3.src.url"
-    url=$(NIX_PATH=.. nix-instantiate --eval -E "$expr" | jq -r)
-    echo "$url"
-    sha256=$(nix-prefetch-url "$url")
-    nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sha256"
-    echo
+  expr="(import <nixpkgs> { system = \"$2\"; config.cudaSupport = true; }).python$1.pkgs.$3.src.url"
+  url=$(NIX_PATH=.. nix-instantiate --eval -E "$expr" | jq -r)
+  echo "$url"
+  sha256=$(nix-prefetch-url "$url")
+  nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sha256"
+  echo
 }
 
 for py in "311" "312" "313"; do
-    prefetch "$py" "x86_64-linux" "jaxlib-bin"
-    prefetch "$py" "aarch64-linux" "jaxlib-bin"
-    prefetch "$py" "aarch64-darwin" "jaxlib-bin"
-    prefetch "$py" "x86_64-linux" "jax-cuda12-plugin"
-    prefetch "$py" "aarch64-linux" "jax-cuda12-plugin"
+  prefetch "$py" "x86_64-linux" "jaxlib-bin"
+  prefetch "$py" "aarch64-linux" "jaxlib-bin"
+  prefetch "$py" "aarch64-darwin" "jaxlib-bin"
+  prefetch "$py" "x86_64-linux" "jax-cuda12-plugin"
+  prefetch "$py" "aarch64-linux" "jax-cuda12-plugin"
 done
 
 for arch in "x86_64-linux" "aarch64-linux"; do
-    prefetch "312" "$arch" "jax-cuda12-pjrt"
+  prefetch "312" "$arch" "jax-cuda12-pjrt"
 done
