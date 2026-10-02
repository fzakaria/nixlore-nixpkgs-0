From: "Aveline Noir" <jm5905938@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breakpad: fix vtable link failure
Date: Fri, 02 Oct 2026 06:51:48 +0000
Message-ID: <569323.patch.bdc67c2423bf@nixpkgs.nixlore.dev>
In-Reply-To: <569323@nixpkgs.nixlore.dev>
References: <569323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569323/commits/bdc67c2423bfcb08900899929d53094baa8511de
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/br/breakpad/fix-vtable-link.patch | 95 +++++++++++++++++++
 pkgs/by-name/br/breakpad/package.nix          |  3 +
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/br/breakpad/fix-vtable-link.patch

diff --git a/pkgs/by-name/br/breakpad/fix-vtable-link.patch b/pkgs/by-name/br/breakpad/fix-vtable-link.patch
new file mode 100644
index 000000000000..baa5ca2a58ba
--- /dev/null
+++ b/pkgs/by-name/br/breakpad/fix-vtable-link.patch
@@ -0,0 +1,95 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Mon, 23 Jun 2026 00:00:00 +0000
+Subject: [PATCH] module_factory: move CreateModule out of line to fix vtable
+ link error
+
+module_factory.h defines BasicModuleFactory::CreateModule and
+FastModuleFactory::CreateModule inline. These inline functions
+construct a {Basic,Fast}SourceLineResolver::Module, whose only
+out-of-line virtual ("key") function lives in
+{basic,fast}_source_line_resolver.cc. Consequently every translation
+unit that includes module_factory.h (notably
+source_line_resolver_base.cc) emits an undefined reference to the
+Module vtable.
+
+With newer linkers (and --as-needed) the binaries that link
+source_line_resolver_base.o but not fast_source_line_resolver.o, such
+as microdump_stackwalk, fail to link with:
+
+  undefined reference to `vtable for
+  google_breakpad::FastSourceLineResolver::Module'
+
+Move the CreateModule definitions out of the header into the
+respective .cc files, which already include module_factory.h and which
+are also where the Module vtables are emitted. This way
+source_line_resolver_base.o no longer references the Fast/Basic Module
+vtables.
+
+Upstream-Status: Submitted [https://github.com/google/breakpad]
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ src/processor/basic_source_line_resolver.cc | 5 +++++
+ src/processor/fast_source_line_resolver.cc  | 5 +++++
+ src/processor/module_factory.h              | 8 ++------
+ 3 files changed, 12 insertions(+), 6 deletions(-)
+
+diff --git a/src/processor/basic_source_line_resolver.cc b/src/processor/basic_source_line_resolver.cc
+index 1111111..2222222 100644
+--- a/src/processor/basic_source_line_resolver.cc
++++ b/src/processor/basic_source_line_resolver.cc
+@@ -108,6 +108,11 @@ static const char* kWhitespace = " \r\n";
+ static const int kMaxErrorsPrinted = 5;
+ static const int kMaxErrorsBeforeBailing = 100;
+
++BasicSourceLineResolver::Module* BasicModuleFactory::CreateModule(
++    const string& name) const {
++  return new BasicSourceLineResolver::Module(name);
++}
++
+ BasicSourceLineResolver::BasicSourceLineResolver() :
+     SourceLineResolverBase(new BasicModuleFactory) { }
+
+diff --git a/src/processor/fast_source_line_resolver.cc b/src/processor/fast_source_line_resolver.cc
+index 1111111..2222222 100644
+--- a/src/processor/fast_source_line_resolver.cc
++++ b/src/processor/fast_source_line_resolver.cc
+@@ -60,6 +60,11 @@ using std::unique_ptr;
+
+ namespace google_breakpad {
+
++FastSourceLineResolver::Module* FastModuleFactory::CreateModule(
++    const string& name) const {
++  return new FastSourceLineResolver::Module(name);
++}
++
+ FastSourceLineResolver::FastSourceLineResolver()
+   : SourceLineResolverBase(new FastModuleFactory) { }
+
+diff --git a/src/processor/module_factory.h b/src/processor/module_factory.h
+index 1111111..2222222 100644
+--- a/src/processor/module_factory.h
++++ b/src/processor/module_factory.h
+@@ -52,18 +52,14 @@ class BasicModuleFactory : public ModuleFactory {
+  public:
+   virtual ~BasicModuleFactory() { }
+   virtual BasicSourceLineResolver::Module* CreateModule(
+-      const string& name) const {
+-    return new BasicSourceLineResolver::Module(name);
+-  }
++      const string& name) const;
+ };
+
+ class FastModuleFactory : public ModuleFactory {
+  public:
+   virtual ~FastModuleFactory() { }
+   virtual FastSourceLineResolver::Module* CreateModule(
+-      const string& name) const {
+-    return new FastSourceLineResolver::Module(name);
+-  }
++      const string& name) const;
+ };
+
+ }  // namespace google_breakpad
+--
+2.49.0
diff --git a/pkgs/by-name/br/breakpad/package.nix b/pkgs/by-name/br/breakpad/package.nix
index 9853e94d8975..14ef9b5187ae 100644
--- a/pkgs/by-name/br/breakpad/package.nix
+++ b/pkgs/by-name/br/breakpad/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "v${finalAttrs.version}";
     hash = "sha256-yk+TSzjmAr9QMTYduKVe/Aizph/NNmSS385pvGJckiQ=";
   };
+  patches = [
+    ./fix-vtable-link.patch
+  ];
 
   strictDeps = true;
 
