From: "Vasileios Papadimas" <papadimas@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ld64: fix undefined behavior in fixup iterators
Date: Mon, 20 Jul 2026 09:58:03 +0000
Message-ID: <543790.patch.c9ee08b2aba7@nixpkgs.nixlore.dev>
In-Reply-To: <543790@nixpkgs.nixlore.dev>
References: <543790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543790/commits/c9ee08b2aba78bd7d240350084e2724bb4ae33b2
X-GitHub-Login: ppdms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several synthesized atom implementations form iterator ranges by taking the address of vector elements at index zero and size. Those expressions are undefined for empty vectors or one-past-the-end, and Clang 21 can compile fixupsEnd() into a trap.

Use vector::data() to construct the ranges. This fixes an aarch64-darwin linker crash when building Backrest with Objective-C tray support.

Assisted-by: OpenAI Codex (gpt-5.6-sol high)
---
 pkgs/by-name/ld/ld64/package.nix              |  3 +-
 ...ndefined-behavior-in-fixup-iterators.patch | 50 +++++++++++++++++++
 2 files changed, 51 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ld/ld64/patches/0022-Fix-undefined-behavior-in-fixup-iterators.patch

diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
index ad2613836ff5..3fe99a8d8e3f 100644
--- a/pkgs/by-name/ld/ld64/package.nix
+++ b/pkgs/by-name/ld/ld64/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/0019-Deduplicate-RPATH-entries.patch
     ./patches/0020-Remove-private-analytics-APIs.patch
     ./patches/0021-Support-text-based-stubs-with-compatible-architectur.patch
+    ./patches/0022-Fix-undefined-behavior-in-fixup-iterators.patch
   ];
 
   prePatch = ''
@@ -143,8 +144,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUseCmakeConfigure = true; # CMake is only needed because it’s used by Meson to find LLVM.
 
-  # Note for overrides: ld64 cannot be built as a debug build because of UB in its iteration implementations,
-  # which trigger libc++ debug assertions due to trying to take the address of the first element of an empty vector.
   mesonBuildType = "release";
 
   mesonFlags = [
diff --git a/pkgs/by-name/ld/ld64/patches/0022-Fix-undefined-behavior-in-fixup-iterators.patch b/pkgs/by-name/ld/ld64/patches/0022-Fix-undefined-behavior-in-fixup-iterators.patch
new file mode 100644
index 000000000000..d18f0567bc04
--- /dev/null
+++ b/pkgs/by-name/ld/ld64/patches/0022-Fix-undefined-behavior-in-fixup-iterators.patch
@@ -0,0 +1,50 @@
+From: Vasileios Papadimas <papadimas@protonmail.com>
+Date: Mon, 20 Jul 2026 12:00:00 +0300
+Subject: [PATCH] Fix undefined behavior in fixup iterators
+
+Taking the address of vector elements at index zero when the vector is
+empty, or at index size for the end iterator, is undefined behavior.
+Recent Clang versions exploit that undefined behavior and emit a trap for
+these implementations, causing ld64 to crash while processing synthesized
+Objective-C atoms.
+
+Use vector::data() to construct the iterator range without indexing outside
+the vector.
+
+Assisted-by: OpenAI Codex (gpt-5.6-sol high)
+---
+ src/ld/passes/dtrace_dof.cpp |  4 ++--
+ src/ld/passes/objc.cpp       | 16 ++++++++--------
+ 2 files changed, 10 insertions(+), 10 deletions(-)
+
+diff --git a/src/ld/passes/dtrace_dof.cpp b/src/ld/passes/dtrace_dof.cpp
+--- a/src/ld/passes/dtrace_dof.cpp
++++ b/src/ld/passes/dtrace_dof.cpp
+@@ -56,2 +56,2 @@ public:
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixups[0]; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(_fixups.data()) + _fixups.size(); }
+diff --git a/src/ld/passes/objc.cpp b/src/ld/passes/objc.cpp
+--- a/src/ld/passes/objc.cpp
++++ b/src/ld/passes/objc.cpp
+@@ -251,2 +251,2 @@ public:
+-	virtual ld::Fixup::iterator				fixupsBegin() const	{ return (ld::Fixup*)&_fixups[0]; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return (ld::Fixup*)&_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const	{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return const_cast<ld::Fixup*>(_fixups.data()) + _fixups.size(); }
+@@ -298,2 +298,2 @@ public:
+-	virtual ld::Fixup::iterator				fixupsBegin() const	{ return (ld::Fixup*)&_fixups[0]; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return (ld::Fixup*)&_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const	{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return const_cast<ld::Fixup*>(_fixups.data()) + _fixups.size(); }
+@@ -338,2 +338,2 @@ public:
+-	virtual ld::Fixup::iterator				fixupsBegin() const	{ return (ld::Fixup*)&_fixups[0]; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return (ld::Fixup*)&_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const	{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return const_cast<ld::Fixup*>(_fixups.data()) + _fixups.size(); }
+@@ -382,2 +382,2 @@ public:
+-	virtual ld::Fixup::iterator			fixupsBegin() const	{ return (ld::Fixup*)&_fixups[0]; }
+-	virtual ld::Fixup::iterator			fixupsEnd()	const	{ return (ld::Fixup*)&_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator			fixupsBegin() const	{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator			fixupsEnd()	const	{ return const_cast<ld::Fixup*>(_fixups.data()) + _fixups.size(); }
