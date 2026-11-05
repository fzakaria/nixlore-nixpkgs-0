From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] awscli: mark for removal
Date: Thu, 05 Nov 2026 11:39:23 +0000
Message-ID: <583585.patch.3ad379e710c0@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585/commits/3ad379e710c0a64f37bc415cf07941b0e2c7efee
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AWS CLI v1 reaches end-of-support on 2027-07-15:
https://aws.amazon.com/blogs/developer/cli-v1-maintenance-mode-announcement
---
 pkgs/by-name/aw/awscli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 935f50fd338f..240790063659 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -82,5 +82,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "aws";
     maintainers = with lib.maintainers; [ anthonyroussel ];
+    problems.removal = {
+      message = "AWS CLI v1 (`awscli`) is deprecated and will be removed from Nixpkgs 27.05. Please switch to `awscli2`.";
+      urls = [ "https://aws.amazon.com/blogs/developer/cli-v1-maintenance-mode-announcement" ];
+    };
   };
 })
