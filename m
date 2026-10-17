From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] mkKops: enable structuredAttrs
Date: Sat, 17 Oct 2026 17:06:13 +0000
Message-ID: <575334.patch.58dc44e5e34a@nixpkgs.nixlore.dev>
In-Reply-To: <575334@nixpkgs.nixlore.dev>
References: <575334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575334/commits/58dc44e5e34ae44063e68bacf5f701f6ee21972f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/applications/networking/cluster/kops/mkkops.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kops/mkkops.nix b/pkgs/applications/networking/cluster/kops/mkkops.nix
index a8f5e582b6de..d28107e4f953 100644
--- a/pkgs/applications/networking/cluster/kops/mkkops.nix
+++ b/pkgs/applications/networking/cluster/kops/mkkops.nix
@@ -25,6 +25,8 @@ lib.extendMkDerivation {
     {
       pname = "kops";
 
+      __structuredAttrs = true;
+
       src = fetchFromGitHub {
         rev = rev;
         owner = "kubernetes";
