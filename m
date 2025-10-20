From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/45] fetchDenoDeps: fix outputHash attrs
Date: Mon, 20 Oct 2025 16:53:41 +0000
Message-ID: <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/c9801acc8c4fac6377d076bc1c102b15bd9cfa6f
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetch-deno-deps/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index ec1b83f59a72..c32c347cb1f4 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -111,9 +111,9 @@ let
         ];
         SSL_CERT_FILE = args.SSL_CERT_FILE or "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
-        outputHashMode = args.outputHashMode or "recursive";
-        outputHash = args.outputHash or hash;
-        outputHashAlgo = args.outputHashAlgo or "sha256";
+        outputHashMode = "recursive";
+        outputHash = hash;
+        outputHashAlgo = "";
 
         meta = (args.meta or { }) // {
           maintainers = [ lib.maintainers.aMOPel ];
