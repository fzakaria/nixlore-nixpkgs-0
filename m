From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: add meta.identifiers.cpeParts
Date: Tue, 27 Oct 2026 16:03:18 +0000
Message-ID: <579691.patch.b2954d500d8c@nixpkgs.nixlore.dev>
In-Reply-To: <579691@nixpkgs.nixlore.dev>
References: <579691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579691/commits/b2954d500d8cc9907a5d282dbc48508435fa782c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

specify CPE metadata for automated CVE matching. see documented
information at https://nixos.org/manual/nixpkgs/unstable/#sec-meta-identifiers-cpe,
and the generated CPE with:
```console
$ nix eval --raw -f . aws-lc.meta.identifiers.cpe
cpe:2.3:a:amazon:aws_libcrypto:5.12.0:*:*:*:*:*:*:*
```

the 5.12.0 release (or any of the 5.x.y releases) does not seem to have
populated into the official NIST CPE search, but older versions are. see
replacing the version with `*` at:
https://nvd.nist.gov/products/cpe/search/results?keyword=cpe:2.3:a:amazon:aws_libcrypto:*:*:*:*:*:*:*:*
---
 pkgs/by-name/aw/aws-lc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 10e16a2b1d75..43ed41f4238d 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -88,6 +88,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "General-purpose cryptographic library maintained by the AWS Cryptography team for AWS and their customers";
     homepage = "https://github.com/aws/aws-lc";
     changelog = "https://github.com/aws/aws-lc/releases/tag/v${finalAttrs.version}";
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "amazon" finalAttrs.version // {
+      product = "aws_libcrypto";
+    };
     license =
       with lib.licenses;
       OR [
