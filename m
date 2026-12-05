From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyxxd: enable strictDeps, structuredAttrs, use tag
Date: Sat, 05 Dec 2026 20:11:10 +0000
Message-ID: <598087.patch.53eefe7dceb6@nixpkgs.nixlore.dev>
In-Reply-To: <598087@nixpkgs.nixlore.dev>
References: <598087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598087/commits/53eefe7dceb6bcd5498194c92aaba4783ca89092
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyxxd/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
index f41b9b15068f..44b683a6a170 100644
--- a/pkgs/by-name/ti/tinyxxd/package.nix
+++ b/pkgs/by-name/ti/tinyxxd/package.nix
@@ -13,10 +13,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     repo = "tinyxxd";
     owner = "xyproto";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-m6YQTaEhaPzV6iAMYir/PbMGiMzCBW0helOLZL0bjqQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
   installFlags = [ "PREFIX=$(out)" ];
