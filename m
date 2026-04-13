From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twisted: disable flaky test on Darwin
Date: Mon, 13 Apr 2026 17:14:13 +0000
Message-ID: <509633.patch.fd2fba48283c@nixpkgs.nixlore.dev>
In-Reply-To: <509633@nixpkgs.nixlore.dev>
References: <509633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509633/commits/fd2fba48283c8818320f975341d4f58c43339abe
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twisted/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index 316a281a106f..c879159bf7f0 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -191,6 +191,9 @@ buildPythonPackage rec {
           # https://github.com/twisted/twisted/blob/twisted-25.5.0/src/twisted/internet/test/test_tcp.py
           "AbortConnectionTests_AsyncioSelectorReactorTests.test_resumeProducingAbort"
           "AbortConnectionTests_AsyncioSelectorReactorTests.test_resumeProducingAbortLater"
+          # Times out under load
+          # TestTimeoutError: reactor still running after 120.0 seconds
+          "AbortConnectionTests_SelectReactorTests.test_fullWriteBuffer"
         ];
       };
     in
