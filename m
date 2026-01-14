From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio: fix build when man-pages are disabled
Date: Wed, 14 Jan 2026 08:24:09 +0000
Message-ID: <479969.patch.ea31e5289984@nixpkgs.nixlore.dev>
In-Reply-To: <479969@nixpkgs.nixlore.dev>
References: <479969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479969/commits/ea31e528998446888386d3298c5d28ce64b14409
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/shared.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/shared.nix b/pkgs/applications/radio/gnuradio/shared.nix
index a5722c9058ee..578748363ced 100644
--- a/pkgs/applications/radio/gnuradio/shared.nix
+++ b/pkgs/applications/radio/gnuradio/shared.nix
@@ -29,6 +29,8 @@ in
 {
   outputs = [
     "out"
+  ]
+  ++ lib.optionals (hasFeature "man-pages") [
     "man"
   ];
   src =
