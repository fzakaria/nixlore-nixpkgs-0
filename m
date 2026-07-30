From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: 1.14.0 -> 1.16.5
Date: Thu, 30 Jul 2026 16:18:04 +0000
Message-ID: <536749.rc3684395924@nixpkgs.nixlore.dev>
In-Reply-To: <536749.patch.2814f22739f1@nixpkgs.nixlore.dev>
References: <536749@nixpkgs.nixlore.dev> <536749.patch.2814f22739f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536749#discussion_r3684395924
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
> @@ -78,6 +82,12 @@ buildPythonPackage (finalAttrs: {
>      "--net-pypiserver"
>    ];
>  
> +  preCheck = ''
> +    substituteInPlace tests/test_imports.py \
> +      --replace-fail '"PYTHONPATH": str(root / "src")' \
> +      '"PYTHONPATH": str(root / "src") + os.pathsep + os.environ.get("PYTHONPATH", "")'
> +  '';

This could be a patch file instead.
```nix
  patches = [ ./test-inject-pythonpath-env.patch ];
```

Then in `./test-inject-pythonpath-env.patch`:
```diff
diff --git a/tests/test_imports.py b/tests/test_imports.py
index 6646d77..f2d14aa 100755
--- a/tests/test_imports.py
+++ b/tests/test_imports.py
@@ -10,7 +10,7 @@ if TYPE_CHECKING:


 def test_importing_util_first_succeeds(root: Path) -> None:
-    env = {**os.environ, "PYTHONPATH": str(root / "src")}
+    env = {**os.environ, "PYTHONPATH": str(root / "src") + os.pathsep + os.environ.get("PYTHONPATH", "")}

     result = subprocess.run(
         [sys.executable, "-c", "import pipx.util; print('Success!')"],
```
