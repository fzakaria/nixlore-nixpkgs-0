From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rcu: set correct `meta.license` for source tarball
Date: Fri, 01 May 2026 16:40:17 +0000
Message-ID: <515536.patch.a4c95800a7b3@nixpkgs.nixlore.dev>
In-Reply-To: <515536@nixpkgs.nixlore.dev>
References: <515536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515536/commits/a4c95800a7b3da5c3b0c6ad933bd71ff4438dc83
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`requireFile` now sets `meta.license` to `lib.licenses.unfree` by
default.
---
 pkgs/by-name/rc/rcu/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 701f9c6c7129..389126e2ce29 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -34,6 +34,10 @@ python3Packages.buildPythonApplication rec {
         name = "rcu-${version}-source.tar.gz";
         hash = "sha256-9YhhsLqAcevjJmENWVWfA1ursPz3mgFz8mzLLSNlXVM=";
         url = "https://www.davisr.me/projects/rcu/";
+        meta = {
+          # `requireFile` sets `lib.licenses.unfree` by default
+          inherit (meta) license;
+        };
       };
     in
     runCommand "${src-tarball.name}-unpacked" { } ''
