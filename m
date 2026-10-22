From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gam: use cacert bundle for the vendored fallback CA file
Date: Thu, 22 Oct 2026 00:23:42 +0000
Message-ID: <577133.patch.a4e862f94ddd@nixpkgs.nixlore.dev>
In-Reply-To: <577133@nixpkgs.nixlore.dev>
References: <577133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577133/commits/a4e862f94ddd4a16abd6335dc2219e085e4e4bee
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ga/gam/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index fc81ffeafaeb..b1fbc3703e9a 100644
--- a/pkgs/by-name/ga/gam/package.nix
+++ b/pkgs/by-name/ga/gam/package.nix
@@ -68,6 +68,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "'export GAMDRIVEDIR=\"$PWD\"'"
   ];
 
+  postFixup = ''
+    rm $out/${python3.sitePackages}/gam/cacerts.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/${python3.sitePackages}/gam/cacerts.pem
+  '';
+
   pythonImportsCheck = [ "gam" ];
 
   passthru.updateScript = nix-update-script { };
