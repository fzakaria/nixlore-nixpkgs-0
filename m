From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] verible: disable on aarch64-darwin
Date: Sun, 07 Sep 2025 22:13:26 +0000
Message-ID: <441058.patch.8b3c7ecd5006@nixpkgs.nixlore.dev>
In-Reply-To: <441058@nixpkgs.nixlore.dev>
References: <441058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441058/commits/8b3c7ecd50064e6ea939e89a14525eb20175f87c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verible/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index ff261c197bc8..209e96929773 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -102,5 +102,10 @@ buildBazelPackage rec {
       hzeller
       newam
     ];
+    badPlatforms = [
+      # ERROR: no such package '@@bazel_tools~xcode_configure_extension~local_config_xcode//':
+      # BUILD file not found in directory '' of external repository
+      "aarch64-darwin"
+    ];
   };
 }
