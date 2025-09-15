From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-c-common: disable flaky test
Date: Mon, 15 Sep 2025 23:39:29 +0000
Message-ID: <443287.patch.f9d809d946c4@nixpkgs.nixlore.dev>
In-Reply-To: <443287@nixpkgs.nixlore.dev>
References: <443287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443287/commits/f9d809d946c448cc55489e55070dd02a15231194
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-c-common/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/aw/aws-c-common/package.nix b/pkgs/by-name/aw/aws-c-common/package.nix
index e2b86d35fec9..33d8dd77c2c1 100644
--- a/pkgs/by-name/aw/aws-c-common/package.nix
+++ b/pkgs/by-name/aw/aws-c-common/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation rec {
     let
       ignoreTests = [
         "promise_test_multiple_waiters"
+        # Flaky test https://github.com/NixOS/nixpkgs/issues/443233
+        "test_memory_usage_maxrss"
       ];
     in
     ''
