From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrangler_1: mark as vulnerable
Date: Thu, 22 Jan 2026 13:33:41 +0000
Message-ID: <482678.patch.b063f055f4de@nixpkgs.nixlore.dev>
In-Reply-To: <482678@nixpkgs.nixlore.dev>
References: <482678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482678/commits/b063f055f4de5856e2a47c21ae417a6e9c73deb4
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See related cve for more infomation:
https://nvd.nist.gov/vuln/detail/CVE-2026-0933
---
 pkgs/by-name/wr/wrangler_1/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wr/wrangler_1/package.nix b/pkgs/by-name/wr/wrangler_1/package.nix
index d118b615be61..f6e1237ed760 100644
--- a/pkgs/by-name/wr/wrangler_1/package.nix
+++ b/pkgs/by-name/wr/wrangler_1/package.nix
@@ -41,6 +41,9 @@ rustPlatform.buildRustPackage rec {
     description = "CLI tool designed for folks who are interested in using Cloudflare Workers";
     mainProgram = "wrangler";
     homepage = "https://github.com/cloudflare/wrangler";
+    knownVulnerabilities = [
+      "CVE-2026-0933: Malicious backdoor via a command injection allowing unauthorized remote code execution"
+    ];
     license = with lib.licenses; [
       asl20 # or
       mit
