From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xeus-cling: mark as working on darwin
Date: Sat, 20 Sep 2025 07:16:36 +0000
Message-ID: <444550.patch.236b7dda5983@nixpkgs.nixlore.dev>
In-Reply-To: <444550@nixpkgs.nixlore.dev>
References: <444550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444550/commits/236b7dda5983e4dd832715bc332b2651bed4dd55
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jupyter-kernels/xeus-cling/default.nix           | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
index 74c666803f24..9588900f6dc5 100644
--- a/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
+++ b/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
@@ -67,11 +67,6 @@ let
     passthru = (oldAttrs.passthru or { }) // {
       unwrapped = xeus-cling-unwrapped;
     };
-
-    meta.badPlatforms = [
-      # fatal error: 'stdlib.h' file not found
-      lib.systems.inspect.patterns.isDarwin
-    ];
   });
 
   mkKernelSpec = std: {
