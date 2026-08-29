From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stirling-pdf: skip tests failing due to expired certs
Date: Sat, 29 Aug 2026 20:08:24 +0000
Message-ID: <557809.patch.1cbbcddcf76c@nixpkgs.nixlore.dev>
In-Reply-To: <557809@nixpkgs.nixlore.dev>
References: <557809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557809/commits/1cbbcddcf76c61e329ae85ccf20ee0c9bcfbac5a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stirling-pdf/package.nix       |  2 ++
 .../skip-tests-with-expired-certs.patch        | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/st/stirling-pdf/skip-tests-with-expired-certs.patch

diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 6712a39e979a..7df229b39622 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # tests require network facilities intentionally unavailable in the Nix sandbox
     ./skip-sandbox-incompatible-tests.patch
+
+    ./skip-tests-with-expired-certs.patch
   ];
 
   postPatch = lib.optionalString isDesktopVariant ''
diff --git a/pkgs/by-name/st/stirling-pdf/skip-tests-with-expired-certs.patch b/pkgs/by-name/st/stirling-pdf/skip-tests-with-expired-certs.patch
new file mode 100644
index 000000000000..2ddf54f645bd
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/skip-tests-with-expired-certs.patch
@@ -0,0 +1,18 @@
+diff --git a/build.gradle b/build.gradle
+index 3a967d1..f43fec0 100644
+--- a/build.gradle
++++ b/build.gradle
+@@ -278,6 +278,13 @@ subprojects {
+     tasks.withType(Test).configureEach {
+         useJUnitPlatform()
+         finalizedBy(jacocoReport)
++
++        filter {
++            excludeTestsMatching "*CertSignControllerTest"
++            excludeTestsMatching "*UntrustedSignerTests"
++            excludeTestsMatching "*SignWithKeystore"
++            excludeTestsMatching "*TrustedAnchorTests"
++        }
+     }
+ 
+     jacocoReport.configure {
