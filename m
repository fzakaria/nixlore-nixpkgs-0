From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-rapidocr-onnxruntime
Date: Mon, 08 Dec 2025 23:02:53 +0000
Message-ID: <439898.c3629387202@nixpkgs.nixlore.dev>
In-Reply-To: <439898@nixpkgs.nixlore.dev>
References: <439898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439898#issuecomment-3629387202
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is still broken in combination with `nixpkgs.config.cudaSupport`, even as version `python3.13-rapidocr-onnxruntime`.
I also received an error message "[Reason: builder failed with exit code 134.](https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3566673975)" when trying to install the `open-webui` package.

What actually worked as a temporary workaround was this [overlay from a comment in #461605 to disable checks](https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3568184115).
```Nix
(final: prev: {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (pyfinal: pyprev: {
      rapidocr-onnxruntime = pyprev.rapidocr-onnxruntime.overridePythonAttrs (oldAttrs: {
        doCheck = false;
        doInstallCheck = false;
        dontCheck = true;
      });
    })
  ];
})
```

There appear to be several issues and PRs about this, some open and some closed, but the problem has apparently existed for quite some time now.

There is an [open PR #451726](https://github.com/NixOS/nixpkgs/pull/451726) with a pending version change.
And another [open PR #382920](https://github.com/NixOS/nixpkgs/pull/382920) regarding broken tests with `cudaSupport` enabled, existing since mid February.

At this point, it would probably be best to simply disable the tests if `nixpkgs.config.cudaSupport` is enabled. The package can't get any more broken than it already is.

However, it prevents the installation of other programs/packages, such as `open-webui` in my example and this doesn't seem to be the only affected package, judging by the comments in other issues.
