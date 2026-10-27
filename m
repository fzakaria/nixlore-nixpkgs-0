From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openapi-core: ignore anyio deprecation warning
Date: Tue, 27 Oct 2026 11:07:38 +0000
Message-ID: <579624.patch.63e66f8969fa@nixpkgs.nixlore.dev>
In-Reply-To: <579624@nixpkgs.nixlore.dev>
References: <579624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579624/commits/63e66f8969fa96eb859bd8de465c6ede6cdfef6c
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

starlette <1.7.0 uses `anyio.abc.BlockingPortal`, which is a deprecated
alias since anyio 4.15.0.

On stable (26.05), we've updated anyio but not starlette, which is still
on version 1.1.0 and therefore still uses the deprecated
`anyio.abc.BlockingPortal` alias.

Hydra: https://hydra.nixos.org/build/350919522

Not-cherry-picked-because: Unstable uses starlette 1.7.0
---
 pkgs/development/python-modules/openapi-core/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
index 3fafd9f25fd4..4b8ccc71c8e6 100644
--- a/pkgs/development/python-modules/openapi-core/default.nix
+++ b/pkgs/development/python-modules/openapi-core/default.nix
@@ -81,6 +81,12 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  pytestFlags = [
+    # starlette <1.7.0 uses `anyio.abc.BlockingPortal`, which is a deprecated
+    # alias since anyio 4.15.0.
+    "-Wignore::DeprecationWarning"
+  ];
+
   disabledTestPaths = [
     # Requires secrets and additional configuration
     "tests/integration/contrib/django/"
