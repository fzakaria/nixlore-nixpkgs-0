From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: 0.12.3 -> 0.13.0
Date: Sat, 18 Oct 2025 17:30:13 +0000
Message-ID: <453124.c3418683304@nixpkgs.nixlore.dev>
In-Reply-To: <453124@nixpkgs.nixlore.dev>
References: <453124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453124#issuecomment-3418683304
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the patch. I think it's in general in good shape. See below though.

---

I think we may have to accommodate to https://github.com/containers/ramalama/commit/5aa484d4c4883a4d382de3e838853df94cffc9a1 that makes some assumptions about file system that don't hold with Nix store paths.

```
./result/bin/ramalama --nocontainer run llama3.2
Error: No specification file found for runtime 'llama.cpp'
```

It happens because `ramalama` config module assumes a package is always installed under`sys.prefix`:

```
DEFAULT_CONFIG_DIRS = [
    Path(f"{sys.prefix}/share/ramalama"),
    Path(f"{sys.prefix}/local/share/ramalama"),
    Path("/etc/ramalama"),
    Path(os.path.expanduser(os.path.join(os.getenv("XDG_DATA_HOME", "~/.local/share"), "ramalama"))),
    Path(os.path.expanduser(os.path.join(os.getenv("XDG_CONFIG_HOME", "~/.config"), "ramalama"))),
]
```

One way to solve it may be:

```diff
diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index e7eb44e7e3ef..80b044496a0a 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -40,6 +40,10 @@ python3Packages.buildPythonApplication rec {
     go-md2man
   ];
 
+  postPatch = ''
+    substituteInPlace ramalama/config.py --replace-fail '{sys.prefix}' $out
+  '';
+
   preBuild = ''
     make docs
   '';
```

...though it's probably not very safe to assume that these two lines are the only ones that refer to `sys.prefix`. A patch could be a better option.

Another option is to mimic development environment which has special handling in ramalama config.py:

```diff
diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index e7eb44e7e3ef..76b8d3cccc78 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   go-md2man,
 
+  python3,
   llama-cpp-vulkan,
   podman,
   withPodman ? true,
@@ -44,7 +45,11 @@ python3Packages.buildPythonApplication rec {
     make docs
   '';
 
-  postInstall = lib.optionalString withPodman ''
+  postInstall = ''
+    cp -r inference-spec $out/${python3.sitePackages}/inference-spec
+    rm -rf $out/share/ramalama/inference
+  ''
+  + lib.optionalString withPodman ''
     wrapProgram $out/bin/ramalama \
       --prefix PATH : ${
         lib.makeBinPath (
```

Note: we probably have more issues related to directory search. E.g. I don't think these are properly loaded on Nix:

```
result/share/ramalama/shortnames.conf
result/share/ramalama/ramalama.conf
```

but it's not an issue to resolve in this PR.

---

Let me know if you need more context on the above.
