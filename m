From: "abstracts33d" <abstract.s33d@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jcs-canonicalize: fix conformance suite attribution
Date: Wed, 20 May 2026 12:07:09 +0000
Message-ID: <522216.patch.6cf1c5f98535@nixpkgs.nixlore.dev>
In-Reply-To: <522216@nixpkgs.nixlore.dev>
References: <522216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522216/commits/6cf1c5f985352741f743d9b90c84cca37151b801
X-GitHub-Login: abstracts33d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package does not ship the RFC 8785 Appendix E test suite; it is
tested against the cyberphone/json-canonicalization reference corpus.
---
 pkgs/by-name/jc/jcs-canonicalize/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jc/jcs-canonicalize/package.nix b/pkgs/by-name/jc/jcs-canonicalize/package.nix
index e0cb6e04c43d..b4a4d0d6137b 100644
--- a/pkgs/by-name/jc/jcs-canonicalize/package.nix
+++ b/pkgs/by-name/jc/jcs-canonicalize/package.nix
@@ -72,9 +72,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       canonical bytes out). The CLI reads JSON from stdin and writes
       canonical JSON to stdout.
 
-      Ships an RFC 8785 Appendix E conformance test suite and a golden-file
-      drift test so consumers can rely on the byte sequence not changing
-      across releases.
+      Tested against the cyberphone/json-canonicalization reference corpus
+      plus a golden-file drift test so consumers can rely on the byte
+      sequence not changing across releases.
     '';
     homepage = "https://github.com/arcanesys/jcs-canonicalize";
     changelog = "https://github.com/arcanesys/jcs-canonicalize/releases/tag/v${finalAttrs.version}";
