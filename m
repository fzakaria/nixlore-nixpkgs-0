From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_foundationdb:_add_patch_for_toml11_=E2=89=A5_4.0?=
Date: Sat, 13 Sep 2025 17:30:27 +0000
Message-ID: <442682.patch.607ef665c5b7@nixpkgs.nixlore.dev>
In-Reply-To: <442682@nixpkgs.nixlore.dev>
References: <442682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442682/commits/607ef665c5b79d429a45114d0df7187c32a4e3e7
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fo/foundationdb/fix-toml11-4.0.patch      | 39 +++++++++++++++++++
 pkgs/by-name/fo/foundationdb/package.nix      |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/fo/foundationdb/fix-toml11-4.0.patch

diff --git a/pkgs/by-name/fo/foundationdb/fix-toml11-4.0.patch b/pkgs/by-name/fo/foundationdb/fix-toml11-4.0.patch
new file mode 100644
index 000000000000..320a2eff7bf2
--- /dev/null
+++ b/pkgs/by-name/fo/foundationdb/fix-toml11-4.0.patch
@@ -0,0 +1,39 @@
+From d4b022955e049793a5eac573f6eb2931686a81ab Mon Sep 17 00:00:00 2001
+From: Emily <hello@emily.moe>
+Date: Mon, 15 Sep 2025 22:09:00 +0100
+Subject: [PATCH] Fix the build with toml11 4.0
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+In toml11 3.0, comments were discarded by default, so this declaration
+was redundant. In toml11 ≥ 4.0, they are preserved by default,
+but opting out is more baroque. It doesn’t seem clear to me why
+discarding comments is specifically relevant here, so I’ve opted
+to simplify the code by using the default uniformly, but a version
+conditional would be possible if this is important.
+
+Many major Linux distributions have already moved to toml11 ≥ 4.0,
+so this simplifies packaging.
+
+(cherry picked from commit 432a9562573828cc45e3475e53feba48c79a8342)
+---
+ fdbserver/SimulatedCluster.actor.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/fdbserver/SimulatedCluster.actor.cpp b/fdbserver/SimulatedCluster.actor.cpp
+index 89d4508ad..4cc11a7bf 100644
+--- a/fdbserver/SimulatedCluster.actor.cpp
++++ b/fdbserver/SimulatedCluster.actor.cpp
+@@ -116,7 +116,7 @@ bool destructed = false;
+ // environment details
+ class TestConfig : public BasicTestConfig {
+ 	class ConfigBuilder {
+-		using value_type = toml::basic_value<toml::discard_comments>;
++		using value_type = toml::value;
+ 		using base_variant = std::
+ 		    variant<int, float, double, bool, std::string, std::vector<int>, std::vector<std::string>, ConfigDBType>;
+ 		using types =
+-- 
+2.51.0
+
diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
index 1682b4b3a69d..f50a90e98a74 100644
--- a/pkgs/by-name/fo/foundationdb/package.nix
+++ b/pkgs/by-name/fo/foundationdb/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
   patches = [
     ./disable-flowbench.patch
     ./don-t-use-static-boost-libs.patch
+    # <https://github.com/apple/foundationdb/pull/12373>
+    ./fix-toml11-4.0.patch
     # GetMsgpack: add 4+ versions of upstream
     # https://github.com/apple/foundationdb/pull/10935
     (fetchpatch {
