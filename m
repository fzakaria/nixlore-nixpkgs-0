From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 83/84] digital: fix build on aarch64-darwin
Date: Mon, 19 Oct 2026 11:50:51 +0000
Message-ID: <575970.patch.7bfcbbed1169@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/7bfcbbed11692534ff378c28630f6b44887b4ca9
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build sandbox on darwin blocks socket operations, but several tests
(the telnet server in DependencyAnalyserTest, and example circuits using
the telnet component in TestExamples/TestExamplesLanguage) bind a
localhost ServerSocket, so they fail with "Operation not permitted" and
the build fails.

Allow local networking in the sandbox so these tests can bind loopback
sockets, as they already do on Linux builders.

Assisted-By: OpenCode (GLM-5.3-Flash)
---
 pkgs/by-name/di/digital/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/di/digital/package.nix b/pkgs/by-name/di/digital/package.nix
index f5049f8282c2..21d45b5d05df 100644
--- a/pkgs/by-name/di/digital/package.nix
+++ b/pkgs/by-name/di/digital/package.nix
@@ -14,6 +14,10 @@ maven.buildMavenPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  # Some tests start telnet servers on localhost, which is blocked by the
+  # darwin build sandbox by default.
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "hneemann";
     repo = "Digital";
