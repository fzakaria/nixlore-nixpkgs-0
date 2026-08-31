From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox*: add cpe parts
Date: Mon, 31 Aug 2026 13:43:51 +0000
Message-ID: <558399.patch.d3fb14bf7335@nixpkgs.nixlore.dev>
In-Reply-To: <558399@nixpkgs.nixlore.dev>
References: <558399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558399/commits/d3fb14bf7335c50a6357a0e54841100e7299ea7f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox/packages/firefox-esr-140.nix          | 7 +++++++
 .../browsers/firefox/packages/firefox-esr-153.nix          | 7 +++++++
 .../networking/browsers/firefox/packages/firefox.nix       | 6 ++++++
 3 files changed, 20 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
index 4fe1cccadb7b..7c35569b2157 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
@@ -24,6 +24,13 @@ buildMozillaMach rec {
     maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
     license = lib.licenses.mpl20;
     mainProgram = "firefox";
+    identifiers.cpeParts = {
+      product = "firefox";
+      sw_edition = "esr";
+      update = "*";
+      vendor = "mozilla";
+      version = lib.removeSuffix "esr" version;
+    };
   };
   tests = {
     inherit (nixosTests) firefox-esr-140;
diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix
index 736f99afa6ac..b7fbd0eb2148 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix
@@ -25,6 +25,13 @@ buildMozillaMach rec {
     maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
     license = lib.licenses.mpl20;
     mainProgram = "firefox";
+    identifiers.cpeParts = {
+      product = "firefox";
+      sw_edition = "esr";
+      update = "*";
+      vendor = "mozilla";
+      version = lib.removeSuffix "esr" version;
+    };
   };
   tests = {
     inherit (nixosTests) firefox-esr-153;
diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
index 70bff435efee..8c9ade933b46 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
@@ -30,6 +30,12 @@ buildMozillaMach rec {
     maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
     license = lib.licenses.mpl20;
     mainProgram = "firefox";
+    identifiers.cpeParts = {
+      inherit version;
+      product = "firefox";
+      update = "*";
+      vendor = "mozilla";
+    };
   };
   tests = {
     inherit (nixosTests) firefox;
