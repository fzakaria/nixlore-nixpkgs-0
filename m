From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: add speech-dispatcher to the wrapper's library path
Date: Sat, 03 Oct 2026 11:01:07 +0000
Message-ID: <569752.patch.6db5425fe6a3@nixpkgs.nixlore.dev>
In-Reply-To: <569752@nixpkgs.nixlore.dev>
References: <569752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569752/commits/6db5425fe6a3c63f2fde8aca5a1e61d6be79a1cb
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With --enable-speech-dispatcher, Chromium loads libspeechd.so.2 for
Web Speech synthesis. The wrapper does not provide it, so voice
enumeration stays empty even when a speech-dispatcher service is running.

Add the client library to the existing runtime path, as Chrome and Edge
do. The shared wrapper also covers ungoogled-chromium, without rebuilding
the browser or changing the upstream opt-in flag.
---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 25a2463a2ec0..f2795d31ff43 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -21,6 +21,7 @@
   runCommand,
   lib,
   libkrb5,
+  speechd-minimal,
   widevine-cdm,
 
   # package customization
@@ -131,6 +132,7 @@ stdenv.mkDerivation {
         gtk3
         gtk4
         libkrb5
+        speechd-minimal
       ];
 
     in
