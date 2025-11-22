From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [25.05] serverless: mark vulnerable
Date: Sat, 22 Nov 2025 21:48:28 +0000
Message-ID: <464112.patch.6597beb0f2fa@nixpkgs.nixlore.dev>
In-Reply-To: <464112@nixpkgs.nixlore.dev>
References: <464112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464112/commits/6597beb0f2fadea8ac44980fd0c38fa22a50faf0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: dropping on master instead of marking vulnerable
---
 pkgs/by-name/se/serverless/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/se/serverless/package.nix b/pkgs/by-name/se/serverless/package.nix
index 72db3efea598..bc4ad43a0986 100644
--- a/pkgs/by-name/se/serverless/package.nix
+++ b/pkgs/by-name/se/serverless/package.nix
@@ -30,5 +30,13 @@ buildNpmPackage rec {
     license = lib.licenses.mit;
     mainProgram = "serverless";
     maintainers = [ ];
+    knownVulnerabilities = [
+      "CVE-2025-7783: form-data uses unsafe random function in form-data for choosing boundary"
+      "CVE-2025-64718: js-yaml has prototype pollution in merge (<<)"
+      "CVE-2022-25883: semver vulnerable to Regular Expression Denial of Service"
+      "and 20 others"
+      "Serverless v3 is no longer maintained by Serverless, and v4 is not suitable for packaging in nixpkgs."
+      "(See https://github.com/NixOS/nixpkgs/pull/464100 for details.)"
+    ];
   };
 }
