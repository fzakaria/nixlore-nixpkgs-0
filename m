From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.real-ladybug: fix build with GCC 16
Date: Fri, 20 Nov 2026 22:47:06 +0000
Message-ID: <591051.patch.6e5c5f1135b3@nixpkgs.nixlore.dev>
In-Reply-To: <591051@nixpkgs.nixlore.dev>
References: <591051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591051/commits/6e5c5f1135b31a826dc17bd3748e565b5832432f
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/real-ladybug/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/real-ladybug/default.nix b/pkgs/development/python-modules/real-ladybug/default.nix
index e074b3984262..ebc0fbb0ca6d 100644
--- a/pkgs/development/python-modules/real-ladybug/default.nix
+++ b/pkgs/development/python-modules/real-ladybug/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage (finalAttrs: {
     [tool.setuptools.package-data]
     real_ladybug = ["*.so", "*.dylib", "*.pyd"]
     TOML
+
+        # GCC 16 no longer includes <cstdint> transitively
+        # https://github.com/LadybugDB/ladybug/pull/373
+        sed -i '1i #include <cstdint>' ../../src/include/common/in_mem_overflow_buffer.h ../../third_party/thrift/Thrift.h
   '';
 
   build-system = [ setuptools ];
