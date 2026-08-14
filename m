From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchfossil: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:29:38 +0000
Message-ID: <552764.patch.af1655e1ec00@nixpkgs.nixlore.dev>
In-Reply-To: <552764@nixpkgs.nixlore.dev>
References: <552764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552764/commits/af1655e1ec0092770308a624eb9748c161fb021b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchfossil/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchfossil/default.nix b/pkgs/build-support/fetchfossil/default.nix
index 9499841dd3ce..e0075fd8361e 100644
--- a/pkgs/build-support/fetchfossil/default.nix
+++ b/pkgs/build-support/fetchfossil/default.nix
@@ -22,6 +22,9 @@ lib.fetchers.withNormalizedHash { } (
       cacert
     ];
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     # Envvar docs are hard to find. A link for the future:
     # https://www.fossil-scm.org/index.html/doc/trunk/www/env-opts.md
     impureEnvVars = [ "http_proxy" ];
