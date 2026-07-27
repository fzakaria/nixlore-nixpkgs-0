From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl: patch known vulnerabilities
Date: Mon, 27 Jul 2026 14:01:38 +0000
Message-ID: <546309.patch.4cbd45857017@nixpkgs.nixlore.dev>
In-Reply-To: <546309@nixpkgs.nixlore.dev>
References: <546309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546309/commits/4cbd458570173ed4ad0324e4f33e9c98256799d0
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SECURITY ADVISORY: All releases through 1.2.6 are affected by CVE-2026-40200 on 32-bit archs, and should be patched.
https://www.openwall.com/lists/musl/2026/04/10/3
SECURITY ADVISORY: All releases through 1.2.6 are affected by CVE-2026-6042. Users who may have iconv exposed to untrusted data should patch to avoid a denial of service.
https://www.openwall.com/lists/oss-security/2026/04/09/19
---
 pkgs/by-name/mu/musl/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index b13ea98e18b7..a5948784c57b 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -94,6 +94,16 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://www.openwall.com/lists/musl/2025/02/13/1/2";
       hash = "sha256-BiD87k6KTlLr4ep14rUdIZfr2iQkicBYaSTq+p6WBqE=";
     })
+    (fetchurl {
+      name = "CVE-2026-6042.patch";
+      url = "https://www.openwall.com/lists/musl/2026/04/03/2/1";
+      hash = "sha256-RE+nDlLKFY+31LrVYGN3kLv49y6AuC//hA3Wb6gwkeM=";
+    })
+    (fetchurl {
+      name = "CVE-2026-40200.patch";
+      url = "https://www.openwall.com/lists/musl/2026/04/10/3/1";
+      hash = "sha256-HuKfZPnKjorXw0l3nWYf9rUhJqJ1ddNYaYE1elLEBvs=";
+    })
     # required for systemd user namespacing and oomd to work correctly on musl
     # drop next release
     # https://git.musl-libc.org/cgit/musl/commit/?id=fde29c04adbab9d5b081bf6717b5458188647f1c
