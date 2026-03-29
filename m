From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot override setup hooks in `python3Packages`
Date: Sun, 29 Mar 2026 05:51:18 +0000
Message-ID: <504614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504614
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
import <nixpkgs> {
	overlays = [ (pkgs: pkgsSuper: {
		python3 = pkgsSuper.python3.override {
			packageOverrides = pythonPackages: pythonPackagesSuper: {

				pytest = throw "overridden pytest is used";
				pytestCheckHook = throw "overridden pytestCheckHook is used";

				some-package = pythonPackages.callPackage (
					{ buildPythonPackage, pytestCheckHook }:
					buildPythonPackage {
						name = "some-package";
						pyproject = true;
						nativeCheckInputs = [ pytestCheckHook ];
					}
				) { };
			};
		};

		pythonPackagesExtensions = pkgsSuper.pythonPackagesExtensions ++ [
			(pythonPackages: pythonPackagesSuper: {
				pytestCheckHook = throw "overridden pytestCheckHook is used";
			})
		];
	}) ];
}
```
Running `nix-build -A python3.pkgs.some-package`, it throws `overridden pytest is used` instead of `overridden pytestCheckHook is used`. I expected latter.

Related: https://discourse.nixos.org/t/how-to-override-disable-python-build-hooks/37374

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504614
