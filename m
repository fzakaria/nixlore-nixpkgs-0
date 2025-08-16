From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python hook offsets wrong (`python3Packages.wrapPython`)
Date: Sat, 16 Aug 2025 20:04:22 +0000
Message-ID: <434307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434307
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offsets should be one stage forward

```diff
diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
index 0bc93d600ea7..4162c7a6b102 100644
--- a/pkgs/development/interpreters/python/wrap-python.nix
+++ b/pkgs/development/interpreters/python/wrap-python.nix
@@ -3,9 +3,12 @@
   python,
   makePythonHook,
   makeWrapper,
-}:
+}@args:
 
 makePythonHook {
+  passthru = {
+    inherit args;
+  };
   name = "wrap-python-hook";
   propagatedBuildInputs = [ makeWrapper ];
   substitutions.sitePackages = python.sitePackages;

```

```
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.python3Packages.wrapPython.__spliced.buildHost.args.python.__spliced
{
  buildBuild = «derivation /nix/store/larsjhyzxl4vbkz6g621ka2d0z9krqcg-python3-3.13.4.drv»;
  buildHost = «derivation /nix/store/larsjhyzxl4vbkz6g621ka2d0z9krqcg-python3-3.13.4.drv»;
  buildTarget = «derivation /nix/store/larsjhyzxl4vbkz6g621ka2d0z9krqcg-python3-3.13.4.drv»;
  hostHost = «derivation /nix/store/larsjhyzxl4vbkz6g621ka2d0z9krqcg-python3-3.13.4.drv»;
  hostTarget = «derivation /nix/store/larsjhyzxl4vbkz6g621ka2d0z9krqcg-python3-3.13.4.drv»;
  targetTarget = «derivation /nix/store/3z9464s7af95ig88zgj1pdv9bjxsi7c9-python3-aarch64-unknown-linux-gnu-3.13.4.drv»;
}

nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.python3Packages.wrapPython.__spliced.buildHost.pythonHost
«derivation /nix/store/larsjhyzxl4vbkz6g621ka2d0z9krqcg-python3-3.13.4.drv»
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.python3Packages.wrapPython.__spliced.buildHost.python
«derivation /nix/store/larsjhyzxl4vbkz6g621ka2d0z9krqcg-python3-3.13.4.drv»
```



https://github.com/NixOS/nixpkgs/pull/228139 does not fix this because it only affects splicing for the packages in the scope

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434307
