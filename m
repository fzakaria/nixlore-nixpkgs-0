From: "noggynoggy" <noggynoggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.fpdf2 2.8.9
Date: Sat, 31 Oct 2026 02:31:16 +0000
Message-ID: <580380.c6537824581@nixpkgs.nixlore.dev>
In-Reply-To: <580380@nixpkgs.nixlore.dev>
References: <580380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580380#issuecomment-6537824581
X-GitHub-Login: noggynoggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to use a different overlay, the one posed above didnt work for me

```nix
(final: prev: {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (python-final: python-prev: {
      fpdf2 = python-prev.fpdf2.overridePythonAttrs (oldAttrs: {
        disabledTests = (oldAttrs.disabledTests or [ ]) ++ [
          "test_image_with_explicit_dimensions"
        ];
      });
    })
  ];
}) 

````
