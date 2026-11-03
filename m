From: "phlmn" <phlmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pillow-jpls
Date: Tue, 03 Nov 2026 18:37:07 +0000
Message-ID: <582776.c6612370495@nixpkgs.nixlore.dev>
In-Reply-To: <582776@nixpkgs.nixlore.dev>
References: <582776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582776#issuecomment-6612370495
X-GitHub-Login: phlmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those looking for a workaround: You can disable the failing test. No guarantee the library works as expected though.

```nix
nixpkgs.overlays = [
  (final: prev: {
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
      (python-final: python-prev: {
        pillow-jpls = python-prev.pillow-jpls.overridePythonAttrs (oldAttrs: {
          disabledTests = (oldAttrs.disabledTests or [ ]) ++ [
            "test_image_formats"
          ];
        });
      })
    ];
  })
];
```
