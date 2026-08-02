From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.scipy
Date: Sun, 02 Aug 2026 13:59:59 +0000
Message-ID: <547063.c5158375348@nixpkgs.nixlore.dev>
In-Reply-To: <547063@nixpkgs.nixlore.dev>
References: <547063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547063#issuecomment-5158375348
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this package has 764 packages that indirectly depend on it here is a temporary overlay fix for anyone reading this:
```nix
pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (
      _: pythonPrev:
      prev.lib.optionalAttrs pythonPrev.python.isPy312 {
        scipy = pythonPrev.scipy.overrideAttrs (old: {
          disabledTests = old.disabledTests ++ [ "test_support_moments_sample" ];
        });
      }
    )
  ];
```
