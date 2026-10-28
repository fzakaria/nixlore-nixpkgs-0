From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unzip: add patch for CVE-2018-1000035
Date: Wed, 28 Oct 2026 16:56:31 +0000
Message-ID: <580127.patch.91109cc6bbe7@nixpkgs.nixlore.dev>
In-Reply-To: <580127@nixpkgs.nixlore.dev>
References: <580127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580127/commits/91109cc6bbe73e5f2bafebb9a673a3d58248e708
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heap overflow in the password prompt (UzpPassword, fileio.c) for
password-protected archives. Patch from Debian (6.0-22+), originally
from SUSE: https://bugs.debian.org/889838

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit e11fafc72bd7fd92cc63d3b60f6447cf9c522844)
---
 pkgs/by-name/un/unzip/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
index 5cc8f41bb05e..3b8c40736190 100644
--- a/pkgs/by-name/un/unzip/package.nix
+++ b/pkgs/by-name/un/unzip/package.nix
@@ -37,6 +37,11 @@ stdenv.mkDerivation rec {
     ./CVE-2016-9844.patch
     ./CVE-2018-18384.patch
     ./dont-hardcode-cc.patch
+    (fetchurl {
+      url = "https://sources.debian.org/data/main/u/unzip/6.0-31/debian/patches/cve-2018-1000035-unzip-buffer-overflow.patch";
+      name = "CVE-2018-1000035-unzip-buffer-overflow.patch";
+      hash = "sha256-TqvD+u3dVuvD1QU0hrYfh1jYQJAnJf1VXTRyz/sJRDc=";
+    })
     (fetchurl {
       url = "https://github.com/madler/unzip/commit/41beb477c5744bc396fa1162ee0c14218ec12213.patch";
       name = "CVE-2019-13232-1.patch";
