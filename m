From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapper: pack relative ELF relocations
Date: Mon, 28 Sep 2026 12:13:49 +0000
Message-ID: <567850.patch.bb7d3961b62d@nixpkgs.nixlore.dev>
In-Reply-To: <567850@nixpkgs.nixlore.dev>
References: <567850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567850/commits/bb7d3961b62dd1f3b6c031df562eb5e1300fd113
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linker option -z pack-relativ-relocs makes the linker generate a
more compact format for relative relocations in position-independent
executables as well as shared libraries.
Enabling it should reduce binary size, especially for packages that need
a lot of relocations.
---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index ae76e7a223f7..7e5cb4204ab7 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -81,6 +81,9 @@ source @out@/nix-support/add-hardening.sh
 extraAfter=()
 extraBefore=(${hardeningLDFlags[@]+"${hardeningLDFlags[@]}"})
 
+# FIXME: any condition?
+extraBefore+=('-z' 'pack-relative-relocs')
+
 if [ -z "${NIX_LINK_TYPE_@suffixSalt@:-}" ]; then
     extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_@suffixSalt@))
     extraBefore+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_BEFORE_@suffixSalt@))
