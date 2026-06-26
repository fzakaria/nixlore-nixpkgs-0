From: "qoh" <qoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.mpv
Date: Fri, 26 Jun 2026 17:38:01 +0000
Message-ID: <535692.c4811922857@nixpkgs.nixlore.dev>
In-Reply-To: <535692@nixpkgs.nixlore.dev>
References: <535692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535692#issuecomment-4811922857
X-GitHub-Login: qoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:
```nix
nixpkgs.overlays = [
  (final: prev: {
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
      (python-final: python-prev: {
        mpv = python-prev.mpv.overridePythonAttrs (oldAttrs: {
          disabledTests = [ "RegressionTests::test_wait_for_property_concurrency" ];
        });
      })
    ];
  })
];
```
Ref:
- [How to override a Python package for all Python versions using extensions? - nixpkgs Python docs](https://github.com/NixOS/nixpkgs/blob/e52b59f96b04a7c87a68596ea36577460574c654/doc/languages-frameworks/python.section.md#how-to-override-a-python-package-for-all-python-versions-using-extensions-how-to-override-a-python-package-for-all-python-versions-using-extensions)
- [Common issues / Non-working tests - nixpkgs Python docs](https://github.com/NixOS/nixpkgs/blob/e52b59f96b04a7c87a68596ea36577460574c654/doc/languages-frameworks/python.section.md#common-issues-common-issues)
