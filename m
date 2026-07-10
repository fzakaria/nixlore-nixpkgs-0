From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] galene-stream: fix asyncio crash on python 3.14
Date: Fri, 10 Jul 2026 09:49:42 +0000
Message-ID: <540266.patch.5309dddc9152@nixpkgs.nixlore.dev>
In-Reply-To: <540266@nixpkgs.nixlore.dev>
References: <540266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540266/commits/5309dddc9152cfc2a2f9c03c34df6bc7ee6ac6ee
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14 drops support for get_event_loop() outside of an active
event loop, which caused galene-stream to crash on startup with a
RuntimeError.

Assisted-By: Google Gemini/Gemini 3.1 Pro (High)
---
 pkgs/by-name/ga/galene-stream/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ga/galene-stream/package.nix b/pkgs/by-name/ga/galene-stream/package.nix
index 245b87ff310b..04f636885ecd 100644
--- a/pkgs/by-name/ga/galene-stream/package.nix
+++ b/pkgs/by-name/ga/galene-stream/package.nix
@@ -29,6 +29,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   postPatch = ''
     substituteInPlace galene_stream/galene.py \
       --replace-fail 'await websockets.connect(status["endpoint"], ssl=ssl_context)' 'await websockets.connect(status["endpoint"], ssl=None if self.insecure else ssl_context)'
+
+    # NOTE: python 3.14 disallows get_event_loop without an active loop, set one
+    substituteInPlace galene_stream/cli.py \
+      --replace-fail 'event_loop = asyncio.get_event_loop()' 'event_loop = asyncio.new_event_loop(); asyncio.set_event_loop(event_loop)'
   '';
 
   strictDeps = true;
