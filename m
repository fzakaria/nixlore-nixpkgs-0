From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp-bin: fix usage as `programs.firefox.package`
Date: Sat, 13 Sep 2025 20:38:53 +0000
Message-ID: <442735.patch.b541b4ba1672@nixpkgs.nixlore.dev>
In-Reply-To: <442735@nixpkgs.nixlore.dev>
References: <442735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442735/commits/b541b4ba1672a5f650d00734d7be7ba7453f7976
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #442254 [0].

Apparently, there is a big difference whether we `wrapFirefox` the
package inside top-level/all-packages.nix or by-name/.

With the latter, using something like

  programs.firefox = {
    enable = true;
    package = pkgs.floorp-bin;
  };

breaks with

  error: function 'anonymous lambda' called with unexpected arguments 'cfg', 'nativeMessagingHosts' and 'extraPrefsFiles'
  at <nixpkgs>/pkgs/by-name/fl/floorp-bin/package.nix:1:1:
      1| {
       | ^
      2|   wrapFirefox,

[0] https://github.com/NixOS/nixpkgs/issues/442254

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/fl/floorp-bin/package.nix | 8 --------
 pkgs/top-level/all-packages.nix        | 4 ++++
 2 files changed, 4 insertions(+), 8 deletions(-)
 delete mode 100644 pkgs/by-name/fl/floorp-bin/package.nix

diff --git a/pkgs/by-name/fl/floorp-bin/package.nix b/pkgs/by-name/fl/floorp-bin/package.nix
deleted file mode 100644
index 0928354e1a39..000000000000
--- a/pkgs/by-name/fl/floorp-bin/package.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{
-  wrapFirefox,
-  floorp-bin-unwrapped,
-}:
-
-wrapFirefox floorp-bin-unwrapped {
-  pname = "floorp-bin";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b16ba063a8a..3e869a50d2c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11630,6 +11630,10 @@ with pkgs;
     ];
   };
 
+  floorp-bin = wrapFirefox floorp-bin-unwrapped {
+    pname = "floorp-bin";
+  };
+
   formiko =
     with python3Packages;
     callPackage ../applications/editors/formiko {
