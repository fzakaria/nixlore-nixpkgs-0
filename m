From: "bokicoder" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpd-mpris: 0.4.1 -> 0.4.3
Date: Wed, 14 Jan 2026 15:24:42 +0000
Message-ID: <480061.patch.828687f82ca2@nixpkgs.nixlore.dev>
In-Reply-To: <480061@nixpkgs.nixlore.dev>
References: <480061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480061/commits/828687f82ca25257cee4904924797613e3e51127
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-mpris/package.nix | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-mpris/package.nix b/pkgs/by-name/mp/mpd-mpris/package.nix
index 8abed8f15f53..181e465d0b4d 100644
--- a/pkgs/by-name/mp/mpd-mpris/package.nix
+++ b/pkgs/by-name/mp/mpd-mpris/package.nix
@@ -2,37 +2,30 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
 buildGoModule rec {
   pname = "mpd-mpris";
-  version = "0.4.1";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "natsukagami";
     repo = "mpd-mpris";
     rev = "v${version}";
-    sha256 = "sha256-QxPkGWpCWiyEbChH9SHeD+SiV8k0c/G7MG/azksP3xU=";
+    sha256 = "sha256-w8OH34JW++OYLpNIHfQvc45dFyU/wVWVa+vEwWb8VqU=";
   };
 
-  patches = [
-    # Makes Exec= path not absolute, see https://github.com/natsukagami/mpd-mpris/pull/42
-    (fetchpatch {
-      url = "https://github.com/natsukagami/mpd-mpris/commit/8a5b53b1aa3174c3ccb1db24fb4e39f90012b98f.patch";
-      hash = "sha256-LArPq+RRPJOs0je1olqg+pK7nvU7UIlrpGtHv2PhIY4=";
-    })
-  ];
-
-  vendorHash = "sha256-HCDJrp9WFB1z+FnYpOI5e/AojtdnpN2ZNtgGVaH/v/Q=";
-
-  doCheck = false;
+  vendorHash = "sha256-ugJEw02jSsfObljDaup31zoQlf2HvwDRUljD7lp7Ys4=";
 
   subPackages = [ "cmd/mpd-mpris" ];
 
+  postPatch = ''
+    substituteInPlace services/mpd-mpris.service --replace-fail "ExecStart=" "ExecStart=$out/bin/"
+  '';
+
   postInstall = ''
-    install -Dm644 mpd-mpris.service $out/lib/systemd/user/mpd-mpris.service
-    install -Dm644 mpd-mpris.desktop $out/etc/xdg/autostart/mpd-mpris.desktop
+    install -Dm644 services/mpd-mpris.service -t $out/lib/systemd/user
+    install -Dm644 mpd-mpris.desktop -t $out/etc/xdg/autostart
   '';
 
   meta = {
