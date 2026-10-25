From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iam-policy-json-to-terraform: exclude web UI
Date: Sun, 25 Oct 2026 14:58:57 +0000
Message-ID: <578837.patch.b14688938d64@nixpkgs.nixlore.dev>
In-Reply-To: <578837@nixpkgs.nixlore.dev>
References: <578837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578837/commits/b14688938d64de42a819f8a83359dffba4e4b67b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/ia/iam-policy-json-to-terraform/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ia/iam-policy-json-to-terraform/package.nix b/pkgs/by-name/ia/iam-policy-json-to-terraform/package.nix
index f47ba97829ee..5ccb9a186ac6 100644
--- a/pkgs/by-name/ia/iam-policy-json-to-terraform/package.nix
+++ b/pkgs/by-name/ia/iam-policy-json-to-terraform/package.nix
@@ -17,6 +17,9 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-HOeMkyH7voQAXCRCdfpv/Cy9oLJDY+DXwh4h2yFf7Nk=";
 
+  # The web UI is for `GOOS=js` only.
+  excludedPackages = [ "web" ];
+
   meta = {
     description = "Small tool to convert an IAM Policy in JSON format into a Terraform aws_iam_policy_document";
     homepage = "https://github.com/flosell/iam-policy-json-to-terraform";
