From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] awscli: mark for removal
Date: Tue, 01 Dec 2026 05:40:30 +0000
Message-ID: <595951.patch.7214e0b4930b@nixpkgs.nixlore.dev>
In-Reply-To: <595951@nixpkgs.nixlore.dev>
References: <595951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595951/commits/7214e0b4930bdf1ef1344d8b46b17fa3ba636fff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AWS CLI v1 reaches end-of-support on 2027-07-15:
https://aws.amazon.com/blogs/developer/cli-v1-maintenance-mode-announcement

(cherry picked from commit 3ad379e710c0a64f37bc415cf07941b0e2c7efee)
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
