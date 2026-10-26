From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shaka-packager: explicitly specify C++17 for abseil-cpp
Date: Mon, 26 Oct 2026 07:45:50 +0000
Message-ID: <579116.patch.f2c9ccd88904@nixpkgs.nixlore.dev>
In-Reply-To: <579116@nixpkgs.nixlore.dev>
References: <579116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579116/commits/f2c9ccd8890410718fa3be7a0dff341027aba440
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 (and thus abseil-cpp) defaults to C++20, which propagates to
shaka-packager and leads to issues with type changes in std::filesystem.
---
 pkgs/by-name/sh/shaka-packager/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shaka-packager/package.nix b/pkgs/by-name/sh/shaka-packager/package.nix
index 4acd7d5526c1..81b2310eb9df 100644
--- a/pkgs/by-name/sh/shaka-packager/package.nix
+++ b/pkgs/by-name/sh/shaka-packager/package.nix
@@ -23,7 +23,11 @@
 let
   # abseil-cpp should be pinned to the branch used by upstream:
   # https://github.com/shaka-project/shaka-packager/tree/main/packager/third_party/abseil-cpp
-  abseil-cpp' = abseil-cpp_202601;
+  abseil-cpp' = abseil-cpp_202601.override {
+    # shaka-packager is not yet compatible with C++20 because of changes to u8path/u8string
+    # in std::filesystem
+    cxxStandard = "17";
+  };
   protobuf' = protobuf.override {
     abseil-cpp = abseil-cpp';
   };
