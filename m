From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] curlFull: fix CVE-2025-10148 patch
Date: Thu, 23 Oct 2025 12:12:31 +0000
Message-ID: <454871.patch.d3f1981d0d9b@nixpkgs.nixlore.dev>
In-Reply-To: <454871@nixpkgs.nixlore.dev>
References: <454871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454871/commits/d3f1981d0d9bdab913681f2fe20566df6a4f76f1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream patch needs a bit of adjustment to build on top of
curl 8.14.1.
---
 .../cu/curlMinimal/CVE-2025-10148-fixed.patch | 57 -------------------
 .../cu/curlMinimal/CVE-2025-10148.patch       |  6 +-
 pkgs/by-name/cu/curlMinimal/package.nix       |  3 +-
 3 files changed, 4 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/by-name/cu/curlMinimal/CVE-2025-10148-fixed.patch

diff --git a/pkgs/by-name/cu/curlMinimal/CVE-2025-10148-fixed.patch b/pkgs/by-name/cu/curlMinimal/CVE-2025-10148-fixed.patch
deleted file mode 100644
index ce9d143ec78a..000000000000
--- a/pkgs/by-name/cu/curlMinimal/CVE-2025-10148-fixed.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From 84db7a9eae8468c0445b15aa806fa7fa806fa0f2 Mon Sep 17 00:00:00 2001
-From: Daniel Stenberg <daniel@haxx.se>
-Date: Mon, 8 Sep 2025 14:14:15 +0200
-Subject: [PATCH] ws: get a new mask for each new outgoing frame
-
-Reported-by: Calvin Ruocco
-Closes #18496
----
- lib/ws.c | 28 +++++++++++++---------------
- 1 file changed, 13 insertions(+), 15 deletions(-)
-
-diff --git a/lib/ws.c b/lib/ws.c
-index e973409b6bf6..3b654281604b 100644
---- a/lib/ws.c
-+++ b/lib/ws.c
-@@ -875,6 +875,18 @@ static CURLcode ws_enc_add_frame(struct Curl_easy *data,
-   enc->payload_remain = enc->payload_len = payload_len;
-   ws_enc_info(enc, data, "sending");
- 
-+  /* 4 bytes random */
-+
-+  n = Curl_rand(data, (unsigned char *)&enc->mask, sizeof(enc->mask));
-+  if(n)
-+    return n;
-+
-+#ifdef DEBUGBUILD
-+  if(getenv("CURL_WS_FORCE_ZERO_MASK"))
-+    /* force the bit mask to 0x00000000, effectively disabling masking */
-+    memset(&enc->mask, 0, sizeof(enc->mask));
-+#endif
-+
-   /* add 4 bytes mask */
-   memcpy(&head[hlen], &enc->mask, 4);
-   hlen += 4;
-@@ -1335,21 +1347,7 @@ CURLcode Curl_ws_accept(struct Curl_easy *data,
-      subprotocol not requested by the client), the client MUST Fail
-      the WebSocket Connection. */
- 
--  /* 4 bytes random */
--
--  result = Curl_rand(data, (unsigned char *)&ws->enc.mask,
--                     sizeof(ws->enc.mask));
--  if(result)
--    return result;
--
--#ifdef DEBUGBUILD
--  if(getenv("CURL_WS_FORCE_ZERO_MASK"))
--    /* force the bit mask to 0x00000000, effectively disabling masking */
--    memset(ws->enc.mask, 0, sizeof(ws->enc.mask));
--#endif
--
--  infof(data, "[WS] Received 101, switch to WebSocket; mask %02x%02x%02x%02x",
--        ws->enc.mask[0], ws->enc.mask[1], ws->enc.mask[2], ws->enc.mask[3]);
-+  infof(data, "[WS] Received 101, switch to WebSocket");
- 
-   /* Install our client writer that decodes WS frames payload */
-   result = Curl_cwriter_create(&ws_dec_writer, data, &ws_cw_decode,
diff --git a/pkgs/by-name/cu/curlMinimal/CVE-2025-10148.patch b/pkgs/by-name/cu/curlMinimal/CVE-2025-10148.patch
index c4681cfe4cf3..ce9d143ec78a 100644
--- a/pkgs/by-name/cu/curlMinimal/CVE-2025-10148.patch
+++ b/pkgs/by-name/cu/curlMinimal/CVE-2025-10148.patch
@@ -19,9 +19,9 @@ index e973409b6bf6..3b654281604b 100644
  
 +  /* 4 bytes random */
 +
-+  result = Curl_rand(data, (unsigned char *)&enc->mask, sizeof(enc->mask));
-+  if(result)
-+    return result;
++  n = Curl_rand(data, (unsigned char *)&enc->mask, sizeof(enc->mask));
++  if(n)
++    return n;
 +
 +#ifdef DEBUGBUILD
 +  if(getenv("CURL_WS_FORCE_ZERO_MASK"))
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 3f51892d3d95..a233660e9792 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -105,8 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./CVE-2025-9086.patch
-    # The unfixed patch is there just to avoid rebuilds for now.
-    (if websocketSupport then ./CVE-2025-10148-fixed.patch else ./CVE-2025-10148.patch)
+    ./CVE-2025-10148.patch
   ];
 
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
