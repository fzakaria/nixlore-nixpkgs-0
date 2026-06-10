From: "davidlghellin" <davidlghellin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysail: init at 0.6.4
Date: Wed, 10 Jun 2026 16:54:02 +0000
Message-ID: <530421.rc3390035766@nixpkgs.nixlore.dev>
In-Reply-To: <530421.rc3389961108@nixpkgs.nixlore.dev>
References: <530421@nixpkgs.nixlore.dev> <530421.rc3389961108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530421#discussion_r3390035766
X-GitHub-Login: davidlghellin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysail/default.nix b/pkgs/development/python-modules/pysail/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  doCheck = false;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = pysail;
> +    };
> +  };

This is the standard idiom for `passthru.tests` across Nixpkgs — e.g. `vdirsyncer`,
  `molecule` and `apprise` all do `package = <attrname>;`. There's no infinite recursion:
  `callPackage` injects the attribute and `passthru` is evaluated lazily, outside the
  derivation hash. The test builds and passes:
```
      $ nix-build -A python3Packages.pysail.tests.version
      /nix/store/...-python3.13-pysail-0.6.4-test-version
```
