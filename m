From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] merve: enable `structuredAttrs`, `strictDeps`, and multiple outputs
Date: Sun, 06 Sep 2026 14:39:23 +0000
Message-ID: <560569.patch.fb3f389bc7dc@nixpkgs.nixlore.dev>
In-Reply-To: <560569@nixpkgs.nixlore.dev>
References: <560569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560569/commits/fb3f389bc7dca0fdcf8380675531ba3f8615235f
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merve/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/me/merve/package.nix b/pkgs/by-name/me/merve/package.nix
index 066ac8fd351d..08a38426257f 100644
--- a/pkgs/by-name/me/merve/package.nix
+++ b/pkgs/by-name/me/merve/package.nix
@@ -15,6 +15,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "merve";
   version = "1.2.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "merve";
