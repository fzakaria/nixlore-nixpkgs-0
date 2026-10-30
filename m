From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: make the vendored botocore prefer the system CA bundle
Date: Fri, 30 Oct 2026 13:26:37 +0000
Message-ID: <580303.rc4424100914@nixpkgs.nixlore.dev>
In-Reply-To: <580303.patch.94e001bef8f3@nixpkgs.nixlore.dev>
References: <580303@nixpkgs.nixlore.dev> <580303.patch.94e001bef8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580303#discussion_r4424100914
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
> @@ -84,6 +85,9 @@ py.pkgs.buildPythonApplication rec {
>      # with a configure script, but we don't as we provide all of the packages
>      # through PYTHONPATH
>      sed -i '/pip>=/d' requirements/bootstrap.txt
> +
> +    ln -sf ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt awscli/botocore/cacert.pem

**[davegallant-pr-review-bot]** This `ln -sf` (and the `cacert` arg) isn't in release-26.05 today. It comes from master 5ee94d0c, so this backport also changes the fallback bundle for the CRT path. Worth stating in the commit message, which currently says it "copies the cacert bundle ... at build time".
