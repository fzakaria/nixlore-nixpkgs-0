From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns-recursor: remove references from --version outputs to reduce closure size
Date: Mon, 02 Nov 2026 07:29:36 +0000
Message-ID: <582120.patch.ed5c312de493@nixpkgs.nixlore.dev>
In-Reply-To: <582120@nixpkgs.nixlore.dev>
References: <582120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582120/commits/ed5c312de4931e64fb5bc5723210666616ab3932
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdns-recursor/package.nix   |  6 ++++++
 pkgs/by-name/pd/pdns-recursor/version.patch | 11 +++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdns-recursor/version.patch

diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
index b7225a31d243..cb321687ff4d 100644
--- a/pkgs/by-name/pd/pdns-recursor/package.nix
+++ b/pkgs/by-name/pd/pdns-recursor/package.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoRoot = "rec-rust-lib/rust";
 
+  # redact configure flags from version output to reduce closure size
+  patches = [ ./version.patch ];
+
   nativeBuildInputs = [
     cargo
     rustc
@@ -69,6 +72,9 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (nixosTests) pdns-recursor ncdns;
   };
 
+  # Use python3 as canary for whether --version references are removed
+  disallowedReferences = [ python3 ];
+
   meta = {
     changelog = "https://doc.powerdns.com/recursor/changelog/${lib.versions.majorMinor finalAttrs.version}.html#change-${finalAttrs.version}";
     description = "Recursive DNS server";
diff --git a/pkgs/by-name/pd/pdns-recursor/version.patch b/pkgs/by-name/pd/pdns-recursor/version.patch
new file mode 100644
index 000000000000..57212c4db281
--- /dev/null
+++ b/pkgs/by-name/pd/pdns-recursor/version.patch
@@ -0,0 +1,11 @@
+--- a/version.cc
++++ b/version.cc
+@@ -189,7 +189,7 @@ string getBuildConfiguration()
+ #define double_escape(s) #s
+ #define escape_quotes(s) double_escape(s)
+   // NOLINTEND(cppcoreguidelines-macro-usage)
+-  ret << "Configured with: " << escape_quotes(PDNS_CONFIG_ARGS) << endl;
++  ret << "Configured with: " << "redacted to reduce closure size" << endl;
+ #undef escape_quotes
+ #undef double_escape
+ #endif
