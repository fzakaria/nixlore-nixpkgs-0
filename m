From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libesmtp: fix loading of the CRAM-MD5 plugin
Date: Thu, 12 Nov 2026 20:45:23 +0000
Message-ID: <587366.patch.6e9f3145a4bd@nixpkgs.nixlore.dev>
In-Reply-To: <587366@nixpkgs.nixlore.dev>
References: <587366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587366/commits/6e9f3145a4bd1569ded753bbe67cf2dec333215c
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin loader looks for sasl-<lowercased mechanism name>, which is
sasl-cram-md5, but meson builds the module as sasl-crammd5, so CRAM-MD5
authentication was never available.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libesmtp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libesmtp/package.nix b/pkgs/by-name/li/libesmtp/package.nix
index 4ac9b9a7db04..bd5328f2d310 100644
--- a/pkgs/by-name/li/libesmtp/package.nix
+++ b/pkgs/by-name/li/libesmtp/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./darwin-exported-symbols.patch
   ];
 
+  # The plugin loader looks for sasl-<lowercased mechanism name>, i.e. sasl-cram-md5
+  postPatch = ''
+    substituteInPlace crammd5/meson.build \
+      --replace-fail "shared_module('crammd5'" "shared_module('cram-md5'"
+  '';
+
   # _POSIX_C_SOURCE hides strlcpy, which meson detects as available
   mesonFlags = lib.optional (stdenv.hostPlatform.libc == "glibc") "-Dc_args=-D_DEFAULT_SOURCE";
 
