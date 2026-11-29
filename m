From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llrCUDA: modernize
Date: Sun, 29 Nov 2026 01:03:56 +0000
Message-ID: <594822.patch.8afc35f6645a@nixpkgs.nixlore.dev>
In-Reply-To: <594822@nixpkgs.nixlore.dev>
References: <594822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594822/commits/8afc35f6645a1d70ee3fe5a899cd139f178bf11c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ll/llrCUDA/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ll/llrCUDA/package.nix b/pkgs/by-name/ll/llrCUDA/package.nix
index 1682362c68c0..7a09565f5b80 100644
--- a/pkgs/by-name/ll/llrCUDA/package.nix
+++ b/pkgs/by-name/ll/llrCUDA/package.nix
@@ -12,6 +12,9 @@ backendStdenv.mkDerivation (finalAttrs: {
   pname = "llrCUDA";
   version = "4.0.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchzip {
     url = "http://jpenne.free.fr/llr4/llrcuda${
       builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version
