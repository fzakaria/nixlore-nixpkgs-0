From: "Alexis (Poliorcetics) Bourget" <ab_contribs@poliorcetiq.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datamodel-code-generator: fix `mainProgram`
Date: Thu, 10 Sep 2026 15:22:27 +0000
Message-ID: <561943.patch.f35afa3df0d7@nixpkgs.nixlore.dev>
In-Reply-To: <561943@nixpkgs.nixlore.dev>
References: <561943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561943/commits/f35afa3df0d71ad8ea929a338138b12bb11f9859
X-GitHub-Login: poliorcetics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently running `nix run nixpkgs#datamodel-code-generator -- --help`
produces an error:

```
error: unable to execute '/nix/store/v99ll0sn384sv52fy4mhxdyqic6438hk-python3.13-datamodel-code-generator-0.71.0/bin/datamodel-code-generator': No such file or directory
```

because of:

```bash
$ nix build nixpkgs#datamodel-code-generator
$ ls -la result/bin/
.r-xr-xr-x 2.9k root  1 Jan  1970 .datamodel-codegen-wrapped
.r-xr-xr-x 1.8k root  1 Jan  1970 datamodel-codegen
```
---
 .../python-modules/datamodel-code-generator/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index 4ab9cc01b5a9..552f1dac8ac4 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -134,6 +134,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/koxudaxi/datamodel-code-generator/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tochiaha ];
-    mainProgram = "datamodel-code-generator";
+    mainProgram = "datamodel-codegen";
   };
 })
