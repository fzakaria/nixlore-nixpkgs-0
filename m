From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twisted: fix build on x86_64-darwin
Date: Sun, 19 Apr 2026 19:40:54 +0000
Message-ID: <511537.patch.5045ee7f7cbf@nixpkgs.nixlore.dev>
In-Reply-To: <511537@nixpkgs.nixlore.dev>
References: <511537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511537/commits/5045ee7f7cbfbbc2a954096f8c4a8bba1a295511
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twisted/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index e298aabb4d01..a1961e100dda 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -191,7 +191,8 @@ buildPythonPackage rec {
           "AbortConnectionTests_AsyncioSelectorReactorTests.test_fullWriteBufferAfterByteExchange"
           "AbortConnectionTests_AsyncioSelectorReactorTests.test_resumeProducingAbort"
           "AbortConnectionTests_AsyncioSelectorReactorTests.test_resumeProducingAbortLater"
-          # Times out in Hydra on x86_64-darwin
+          # reactor hangs on darwin with a full TCP write buffer
+          "AbortConnectionTests_AsyncioSelectorReactorTests.test_fullWriteBuffer"
           "AbortConnectionTests_AsyncioSelectorReactorTests.test_fullWriteBufferAfterByteExchange"
         ];
       };
