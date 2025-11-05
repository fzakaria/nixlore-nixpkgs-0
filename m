From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildMozillaMach: disable -aarch64-enable-copy-propagation for darwin
Date: Wed, 05 Nov 2025 02:47:50 +0000
Message-ID: <458701.patch.afebdadb8a03@nixpkgs.nixlore.dev>
In-Reply-To: <458701@nixpkgs.nixlore.dev>
References: <458701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458701/commits/afebdadb8a03e38a0966449c0363b1535120dd34
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per [1], this fixes firefox crashes when loading png favicons when built
with llvm 21.

[1]: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3488408521

Related: #453372
---
 pkgs/build-support/build-mozilla-mach/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 610bd353568a..e2d9d2088232 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -390,6 +390,14 @@ buildStdenv.mkDerivation {
 
   setOutputFlags = false; # `./mach configure` doesn't understand `--*dir=` flags.
 
+  # Workaround for a bug in llvm21 aarch implementation. See:
+  # https://github.com/llvm/llvm-project/pull/129889#issuecomment-3486541843
+  # https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3494078544
+  # https://bugzilla.mozilla.org/show_bug.cgi?id=1995582#c16
+  CPPFLAGS = lib.optionalString (
+    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
+  ) "-mllvm -aarch64-enable-copy-propagation=false";
+
   preConfigure = ''
     # Runs autoconf through ./mach configure in configurePhase
     configureScript="$(realpath ./mach) configure"
