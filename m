From: "Vlad Petrov" <ejiek@tpobeh.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mark: 16.6.0 -> 16.8.9
Date: Wed, 29 Jul 2026 18:22:09 +0000
Message-ID: <547161.patch.9b7ecae5a170@nixpkgs.nixlore.dev>
In-Reply-To: <547161@nixpkgs.nixlore.dev>
References: <547161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547161/commits/9b7ecae5a1700c3465584f53c93421de6b008d3f
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/ma/mark/package.nix | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mark/package.nix b/pkgs/by-name/ma/mark/package.nix
index 9da7683e1c8b..25b1951bffa8 100644
--- a/pkgs/by-name/ma/mark/package.nix
+++ b/pkgs/by-name/ma/mark/package.nix
@@ -1,23 +1,24 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  iana-etc,
+  libredirect,
 }:
 
-# Tests with go 1.24 do not work. For now
-# https://github.com/kovetskiy/mark/pull/581#issuecomment-2797872996
 buildGoModule (finalAttrs: {
   pname = "mark";
-  version = "16.6.0";
+  version = "16.8.9";
 
   src = fetchFromGitHub {
     owner = "kovetskiy";
     repo = "mark";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-kpWY+8r6ILHmZr1VWO+4rj8tLqzyucsDNPnoPaF1IkU=";
+    sha256 = "sha256-tIixIAgMooDONu1ZcU0tTFM0DR+j2R4gcO9s1tA0x9I=";
   };
 
-  vendorHash = "sha256-vJn/bFhbnDY0OfuD9swvt/X5Pb0nWpaoHc1iwWCVwpg=";
+  vendorHash = "sha256-DR3ma5pliR7C1gJ+b2gbWEIEEb+QaH7hSSc9mroA5Tc=";
 
   ldflags = [
     "-s"
@@ -25,18 +26,35 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libredirect.hook ];
+
+  # goldmark-katex pulls in modernc.org/libc, whose vendored netdb package reads
+  # /etc/protocols and /etc/services during package init. It falls back to a
+  # built-in table when they do not exist, but panics when they exist and are
+  # unreadable, which is what the Darwin sandbox produces.
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
+  '';
+
   checkFlags =
     let
       skippedTests = [
         # Expects to be able to launch google-chrome
         "TestExtractMermaidImage"
         "TestExtractD2Image/example"
+        "TestAttachmentFilenameAttributeIsEscaped"
+        "TestDiagramWithoutTitleHasNoCaption"
+        "TestDiagramWithTitleKeepsCaption"
       ];
     in
     [
       "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
     ];
 
+  # confluence/api_test.go serves a mock Confluence API over httptest, which
+  # binds a localhost listener.
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Tool for syncing your markdown documentation with Atlassian Confluence pages";
     mainProgram = "mark";
