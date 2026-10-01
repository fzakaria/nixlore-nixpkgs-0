From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golly: fix build with GCC 16
Date: Thu, 01 Oct 2026 22:26:14 +0000
Message-ID: <569210.patch.6f7113942b53@nixpkgs.nixlore.dev>
In-Reply-To: <569210@nixpkgs.nixlore.dev>
References: <569210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569210/commits/6f7113942b534a6b1b496300cfdb005139226bfe
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qualify the global popcount option so it does not conflict with std::popcount from libstdc++.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/go/golly/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/go/golly/package.nix b/pkgs/by-name/go/golly/package.nix
index b694632a2853..c18df599c950 100644
--- a/pkgs/by-name/go/golly/package.nix
+++ b/pkgs/by-name/go/golly/package.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace wxprefs.cpp \
       --replace-fail 'PYTHON_SHLIB' '${python3}/lib/libpython3.so'
+
+    substituteInPlace ../cmdline/bgolly.cpp \
+      --replace-fail '&popcount' '&::popcount' \
+      --replace-fail 'if (popcount)' 'if (::popcount)'
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace makefile-gtk \
