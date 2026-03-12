From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-{unwrapped,desktop}: 4.10.5 -> 4.11.1
Date: Thu, 12 Mar 2026 09:18:49 +0000
Message-ID: <498877.c4045175452@nixpkgs.nixlore.dev>
In-Reply-To: <498877@nixpkgs.nixlore.dev>
References: <498877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498877#issuecomment-4045175452
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to make voice/video calls work with `cinny-desktop` yet. Perhaps we can try to fix this later.

I tried with

```diff
@@ -84,7 +85,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
     openssl
-    webkitgtk_4_1
+    (webkitgtk_4_1.override { enableExperimental = true; })
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
   ];
```
but this still seems to be insufficient.
