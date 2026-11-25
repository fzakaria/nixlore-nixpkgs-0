From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbd: add compression libraries to executable RUNPATH on musl
Date: Wed, 25 Nov 2026 11:18:50 +0000
Message-ID: <592993.patch.79b94f4b6b63@nixpkgs.nixlore.dev>
In-Reply-To: <592993@nixpkgs.nixlore.dev>
References: <592993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592993/commits/79b94f4b6b6371c0d41b872f8a5a3ee2161048df
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbd/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
index 4b0d29ed563e..42427ec49ebc 100644
--- a/pkgs/by-name/kb/kbd/package.nix
+++ b/pkgs/by-name/kb/kbd/package.nix
@@ -102,6 +102,18 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withVlock [ pam ];
 
+  # musl's dlopen() does not search the calling shared library's (libkbdfile.so)
+  # DT_RUNPATH; executables like loadkeys/setfont must carry the compression
+  # library paths in their own RUNPATH so libkbdfile can dlopen them.
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isMusl (
+    map lib.getLib [
+      zlib
+      bzip2
+      xz
+      zstd
+    ]
+  );
+
   postInstall = ''
     substituteInPlace $out/bin/unicode_{start,stop} \
       --replace-fail /usr/bin/tty ${coreutils}/bin/tty
