From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marksman: fix darwin sandbox build
Date: Tue, 17 Feb 2026 00:31:13 +0000
Message-ID: <491218.patch.7333e545b3b8@nixpkgs.nixlore.dev>
In-Reply-To: <491218@nixpkgs.nixlore.dev>
References: <491218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491218/commits/7333e545b3b88a753db1143a3401403fe2bda1b1
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marksman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
index 5523d8eeacc1..814d0c6785fd 100644
--- a/pkgs/by-name/ma/marksman/package.nix
+++ b/pkgs/by-name/ma/marksman/package.nix
@@ -26,6 +26,8 @@ buildDotnetModule (finalAttrs: {
   dotnetBuildFlags = [ "-p:VersionString=${finalAttrs.version}" ];
 
   __darwinAllowLocalNetworking = true;
+  # vstest.console process failed to connect to testhost process after 90 seconds
+  sandboxProfile = ''(allow network* (remote ip "*:*"))'';
 
   doCheck = true;
   testProjectFile = "Tests/Tests.fsproj";
