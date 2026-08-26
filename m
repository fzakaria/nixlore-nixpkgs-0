From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] delly: remove `postPatch` modification
Date: Wed, 26 Aug 2026 20:22:06 +0000
Message-ID: <556825.patch.8db75176ca04@nixpkgs.nixlore.dev>
In-Reply-To: <556825@nixpkgs.nixlore.dev>
References: <556825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556825/commits/8db75176ca040c9d54967d305a34ec2d04301625
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* In Sept 2024 (https://github.com/NixOS/nixpkgs/commit/a9275e71f84c148a47ddabe5bcb5950d2d8ba1da),
  a postPatch modification to Makefile was added to downgrade from c++17
  to c++14. I don't understand the initial reasoning behind the change,
  but as of today this causes compilation error on `aarch64-darwin`:

  ```
  src/modvcf.h:147:29: error: no template named 'void_t' in namespace 'std'; did you mean 'boost::void_t'?
    147 |   struct _HasMinCpgDepth<T, std::void_t<decltype(std::declval<T>().minCpgDepth)>> : std::true_type {};
        |                             ^~~~~~~~~~~
        |                             boost::void_t
  ```

  Compiling/building project with c++17 resolves the problem.

Resolves: #556820
---
 pkgs/by-name/de/delly/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/de/delly/package.nix b/pkgs/by-name/de/delly/package.nix
index 24bcc5cd02f6..38ae3f74f5f9 100644
--- a/pkgs/by-name/de/delly/package.nix
+++ b/pkgs/by-name/de/delly/package.nix
@@ -23,11 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-W7qPiwYwTv26XLlBX2ZCTu6HGZrKcb4rlY2DCllm21w=";
   };
 
-  postPatch = lib.optionalString stdenv.cc.isClang ''
-    substituteInPlace Makefile \
-      --replace-fail "-std=c++17" "-std=c++14"
-  '';
-
   buildInputs = [
     boost
     bzip2
