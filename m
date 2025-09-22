From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] podman: patch CVE-2025-9566
Date: Mon, 22 Sep 2025 09:48:06 +0000
Message-ID: <445181.patch.4f2d8275f9ef@nixpkgs.nixlore.dev>
In-Reply-To: <445181@nixpkgs.nixlore.dev>
References: <445181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445181/commits/4f2d8275f9efd64780b8103d969a598fe446ee41
X-GitHub-Login: m-j-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 568c5f6410ff..c959352b75df 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -92,6 +92,11 @@ buildGoModule rec {
       url = "https://github.com/containers/podman/commit/726b506acc8a00d99f1a3a1357ecf619a1f798c3.patch?full_index=1";
       hash = "sha256-QtlQJHDaoyh7ER7tLSUuuxgh6nV4xxivuC+Lh2RswAU=";
     })
+    (fetchpatch2 {
+      name = "CVE-2025-9566.patch";
+      url = "https://github.com/containers/podman/commit/43fbde4e665fe6cee6921868f04b7ccd3de5ad89.patch?full_index=1";
+      hash = "sha256-lusclGjfK5BxPuLMR3yzpFOIOji2DzOsiRar0DvDt5M=";
+    })
 
     # we intentionally don't build and install the helper so we shouldn't display messages to users about it
     ./rm-podman-mac-helper-msg.patch
