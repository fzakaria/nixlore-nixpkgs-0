From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fetchtorrent: use Transmission 4
Date: Mon, 27 Oct 2025 02:00:43 +0000
Message-ID: <456060.patch.f8b2fc54c895@nixpkgs.nixlore.dev>
In-Reply-To: <456060@nixpkgs.nixlore.dev>
References: <456060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456060/commits/f8b2fc54c895eb878816e7cb27bdbf3512fd3a87
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t know why setting `--config-dir` breaks the finish script
with Transmission 4, but I don’t really feel like spending more
time investigating than I already did. It does still respect the
passed settings, since we were passing the default location anyway.
---
 pkgs/build-support/fetchtorrent/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
index 5848c3e25f00..d3828602594e 100644
--- a/pkgs/build-support/fetchtorrent/default.nix
+++ b/pkgs/build-support/fetchtorrent/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   runCommand,
-  transmission_3_noSystemd,
+  transmission_4,
   rqbit,
   writeShellScript,
   formats,
@@ -97,7 +97,7 @@ runCommand name
     ]
     ++ (
       if (backend == "transmission") then
-        [ transmission_3_noSystemd ]
+        [ transmission_4 ]
       else if (backend == "rqbit") then
         [ rqbit ]
       else
@@ -132,7 +132,6 @@ runCommand name
             --portmap \
             --finish ${transmissionFinishScript} \
             --download-dir "$downloadedDirectory" \
-            --config-dir "$HOME"/.config/transmission \
             "$url"
       ''
     else
