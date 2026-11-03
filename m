From: "noggynoggy" <noggynoggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] python3Packages.urllib3-future: skip failing tests
Date: Tue, 03 Nov 2026 01:08:37 +0000
Message-ID: <582462.c6592681569@nixpkgs.nixlore.dev>
In-Reply-To: <582462@nixpkgs.nixlore.dev>
References: <582462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582462#issuecomment-6592681569
X-GitHub-Login: noggynoggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not limited to 3.14. I reproduced it with 3.13.

You can temporarily "fix" this by disabling the tests as an overlay:

```nix
(final: prev: {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (python-final: python-prev: {
      urllib3-future = python-prev.urllib3-future.overridePythonAttrs (oldAttrs: {
        disabledTests = (oldAttrs.disabledTests or [ ]) ++ [
          "test_chunked_decoding_gzip_swallow_garbage"
          "test_chunked_decoding_gzip_swallow_garbage"
          "test_start_closed_socket"
        ];
      });
    })
  ];
}) 
```
