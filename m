From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssl_fips: init at 3.1.2
Date: Sat, 18 Oct 2025 16:56:13 +0000
Message-ID: <453273.patch.6a58c6ab0352@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273/commits/6a58c6ab035276f72171219f5750e4755642ce25
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* openssl 3.1.2 is the latest FIPS validated version
---
 pkgs/development/libraries/openssl/default.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix                |  5 +++++
 2 files changed, 20 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 2d9a85fd7ad4..4aad2d71790c 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -532,6 +532,21 @@ in
 
     extraMeta = {
       license = lib.licenses.asl20;
+      knownVulnerabilities = [
+        "CVE-2023-4807 - Low: POLY1305 MAC implementation corrupts XMM registers on Windows"
+        "CVE-2023-5363 - Moderate: Incorrect cipher key & IV length processing"
+        "CVE-2023-5678 - Low: Excessive time spent in DH check / generation with large Q parameter value"
+        "CVE-2023-6129 - Low: POLY1305 MAC implementation corrupts vector registers on PowerPC"
+        "CVE-2023-6237 - Low: Excessive time spent checking invalid RSA public keys"
+        "CVE-2024-0727 - Low: PKCS12 Decoding crashes"
+        "CVE-2024-2511 - Low: Unbounded memory growth with session handling in TLSv1.3"
+        "CVE-2024-4603 - Low: Excessive time spent checking DSA keys and parameters"
+        "CVE-2024-4741 - Low: Use After Free with SSL_free_buffers"
+        "CVE-2024-5535 - Low: SSL_select_next_proto buffer overread"
+        "CVE-2024-6119 - Moderate: Possible denial of service in X.509 name checks"
+        "CVE-2024-9143 - Low: Low-level invalid GF(2^m) parameters lead to OOB memory access"
+        "CVE-2024-13176 - Low: Timing side-channel in ECDSA signature computation"
+      ];
     };
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f3a15e76c14..a9abe3f14219 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6519,6 +6519,11 @@ with pkgs;
 
   openssl = openssl_3_6;
 
+  # don't expose 3.1.2 as it's insecure
+  openssl_fips = (callPackages ../development/libraries/openssl { }).openssl_3_1_2.override {
+    enableFIPS = true;
+  };
+
   openssl_oqs = openssl.override {
     providers = [
       {
