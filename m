From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_22: fix flaky test
Date: Thu, 10 Dec 2026 23:20:36 +0000
Message-ID: <600550.patch.c602cc7019ef@nixpkgs.nixlore.dev>
In-Reply-To: <600550@nixpkgs.nixlore.dev>
References: <600550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600550/commits/c602cc7019ef02392bb2e6b18ade0515052907fc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de61edaea5713997ed8d5577b5c3f766ccb7f2c6)
---
 pkgs/development/web/nodejs/v22.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 53c4493e359a..58fa84200917 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -65,6 +65,21 @@ buildNodejs {
         hash = "sha256-RcmWiTpWYwA952nNmhaiq4zw/iuVAXFnuTeuB6ltR1U=";
         includes = [ "test/fixtures/wpt/url/resources/urltestdata.json" ];
       })
+
+      # Fix flaky test
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/441027af47d840c46f6ad649569a1ffec1e0f94d.patch?full_index=1";
+        hash = "sha256-hVGyHfeyTV8yerfqxmM5dEsNg4tx2Lqv8QJcDWFHX+Y=";
+        includes = [ "test/sequential/test-performance-eventloopdelay.js" ];
+      })
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/87e8e8bbdec5f668f1499f92327caafd20e82187.patch?full_index=1";
+        hash = "sha256-HQJVWicAHWS9AlPqHNg95V6BsCIIbUpOEpYGAqRuKRU=";
+      })
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/d6be71567e7688531361f49d64f5cd85ec18585b.patch?full_index=1";
+        hash = "sha256-l+t9vJRVIzk6q7UYvWYUN//dkqhlyLPTIsYopMsHfaY=";
+      })
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
       # Fix builds with shared llhttp
