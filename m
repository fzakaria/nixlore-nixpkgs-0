From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/27] build-support/fetchtorrent: remove assertMsg usage
Date: Tue, 26 May 2026 18:28:41 +0000
Message-ID: <524535.patch.9137068a86f4@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/9137068a86f46ab3b69929f6994e01ba70bafa29
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchtorrent/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
index 5eb6aa5f7241..807ceb418786 100644
--- a/pkgs/build-support/fetchtorrent/default.nix
+++ b/pkgs/build-support/fetchtorrent/default.nix
@@ -83,12 +83,16 @@ let
     else
       [ ];
 in
-assert lib.assertMsg (config != { } -> backend == "transmission") ''
-  json config for configuring fetchtorrent only works with the transmission backend
-'';
-assert lib.assertMsg (backend == "transmission" -> flatten') ''
-  `flatten = false` is only supported by the rqbit backend for fetchtorrent
-'';
+assert
+  (config != { } -> backend == "transmission")
+  || throw ''
+    json config for configuring fetchtorrent only works with the transmission backend
+  '';
+assert
+  (backend == "transmission" -> flatten')
+  || throw ''
+    `flatten = false` is only supported by the rqbit backend for fetchtorrent
+  '';
 runCommand name
   {
     inherit meta;
