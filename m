From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make overridable
Date: Thu, 26 Mar 2026 12:43:16 +0000
Message-ID: <503686.r4013835595@nixpkgs.nixlore.dev>
In-Reply-To: <503686@nixpkgs.nixlore.dev>
References: <503686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503686#pullrequestreview-4013835595
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

How does this help injecting patches specifically?

When I override a random test like this:

```
{
  name = "misc";
  pythonTestDriverPackage = pkgs.nixos-test-driver.overridePythonAttrs (_: {
    patches = [
      ~/.bashrc
    ];
  });
```

I get the following eval-error:

```
       error: attribute 'override' missing
       at /home/ma27/Projects/nixpkgs-hack/nixos/lib/testing/driver.nix:12:47:
           11|   # the respective qemu version and with or without ocr support
           12|   testDriver = config.pythonTestDriverPackage.override {
             |                                               ^
           13|     inherit (config) enableOCR extraPythonPackages;

       note: trace involved the following derivations:
       derivation 'vm-test-run-misc'
       derivation 'nixos-test-driver-misc'
```

(yes, `.bashrc` isn't a patch on my system, this is just to prove a point ;-) )
