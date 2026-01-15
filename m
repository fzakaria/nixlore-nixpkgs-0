From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] paperless-ngx: add patch for GHSA-7cq3-mhxq-w946
Date: Thu, 15 Jan 2026 10:07:56 +0000
Message-ID: <480319.patch.8a5327cc7a92@nixpkgs.nixlore.dev>
In-Reply-To: <480319@nixpkgs.nixlore.dev>
References: <480319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480319/commits/8a5327cc7a927cd3d19fd7018acf9e20235ffacf
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/paperless-ngx/paperless-ngx/security/advisories/GHSA-7cq3-mhxq-w946

Not-cherry-picked-because: version on stable too old for bump
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 1aace6eff752..3f604949f983 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -164,6 +164,11 @@ python.pkgs.buildPythonApplication rec {
       url = "https://github.com/paperless-ngx/paperless-ngx/commit/9bdbfd362f4a15f8de109ca959f04e3a7d8a39d0.patch";
       hash = "sha256-1iiOeWKvBoHFLa1QySkXYTbX5CVF3VQDWno6A/SinCs=";
     })
+    (fetchpatch {
+      name = "GHSA-7cq3-mhxq-w946.patch";
+      url = "https://github.com/paperless-ngx/paperless-ngx/commit/bf38ae98f1ac3bae2c6006888a8705e42fbb804f.patch";
+      hash = "sha256-ATjtB7dmrXk/R+zjc0y2jJkmvVN7Gmqf0aWMRG9EN7I=";
+    })
   ];
 
   postPatch = ''
@@ -252,6 +257,7 @@ python.pkgs.buildPythonApplication rec {
       pyzbar
       rapidfuzz
       redis
+      regex
       scikit-learn
       setproctitle
       tika-client
