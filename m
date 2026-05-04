From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] darwin.libpcap: 140 -> 144
Date: Mon, 04 May 2026 09:23:10 +0000
Message-ID: <516396.patch.b0afb22046ee@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/b0afb22046eea3fa591f331017ad17a5627b0fd9
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/libpcap/compare/libpcap-140...libpcap-144
---
 pkgs/os-specific/darwin/by-name/li/libpcap/package.nix | 4 +++-
 pkgs/os-specific/darwin/sourceRelease/versions.json    | 4 ++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix b/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix
index a97f166faa7b..a3709b0809ac 100644
--- a/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix
+++ b/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix
@@ -26,7 +26,9 @@ let
       unifdef -x 1 -DPRIVATE -o "$out/include/net/droptap.h" '${xnu}/bsd/net/droptap.h'
       unifdef -x 1 -DPRIVATE -o "$out/include/net/iptap.h" '${xnu}/bsd/net/iptap.h'
       unifdef -x 1 -DPRIVATE -o "$out/include/net/pktap.h" '${xnu}/bsd/net/pktap.h'
-      unifdef -x 1 -DPRIVATE -o "$out/include/net/bpf.h" '${xnu}/bsd/net/bpf.h'
+      unifdef -x 1 -DPRIVATE -UMODULES_SUPPORTED -o "$out/include/net/bpf.h" '${xnu}/bsd/net/bpf.h'
+      install -D -t "$out/include/net" \
+        '${xnu}/bsd/net/bpf_private.h'
 
       cat <<EOF > "$out/include/net/if.h"
       #pragma once
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index 44d9d9ccd4ca..3b021e6e965d 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -204,8 +204,8 @@
     "version": "792.80.2"
   },
   "libpcap": {
-    "hash": "sha256-DqINoombdui5N6lNHcZ07c7LrVum4f8fFK89ymdCd0c=",
-    "version": "140"
+    "hash": "sha256-G7CL3pCCmxOoZ+ouA+xfOeDgvLcT9AN9zyrx+cL2Ge4=",
+    "version": "144"
   },
   "libplatform": {
     "hash": "sha256-m1g1suIbEA4g7vWEKYR9x+g0aaXSjvR0IRy4jCU+y0w=",
