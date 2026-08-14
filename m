From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchhg: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:28:29 +0000
Message-ID: <552760.patch.62fee36f42de@nixpkgs.nixlore.dev>
In-Reply-To: <552760@nixpkgs.nixlore.dev>
References: <552760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552760/commits/62fee36f42deb6f7d62415ae932f4299f8a209c1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchhg/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
index d53e39699d35..acf1621bb1db 100644
--- a/pkgs/build-support/fetchhg/default.nix
+++ b/pkgs/build-support/fetchhg/default.nix
@@ -24,6 +24,9 @@ lib.extendMkDerivation {
       builder = ./builder.sh;
       nativeBuildInputs = [ mercurial ];
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
       subrepoClause = lib.optionalString fetchSubrepos "S";
