From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildUBoot: provide more build-time tools
Date: Fri, 28 Aug 2026 07:03:11 +0000
Message-ID: <557272.patch.5ee15e90bffe@nixpkgs.nixlore.dev>
In-Reply-To: <557272@nixpkgs.nixlore.dev>
References: <557272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557272/commits/5ee15e90bffec01d0f9653db71bf2172fd59640d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for building various TI K3 U-Boot builds.
---
 pkgs/misc/uboot/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 95d589220a20..9473c791c13e 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -91,9 +91,12 @@ let
           flex
           installShellFiles
           (buildPackages.python3.withPackages (p: [
+            p.jsonschema
             p.libfdt
-            p.setuptools # for pkg_resources
+            p.pyaml
             p.pyelftools
+            p.setuptools # for pkg_resources
+            p.yamllint
           ]))
           swig
           which # for scripts/dtc-version.sh
