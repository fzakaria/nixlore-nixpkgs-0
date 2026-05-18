From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apachetomcatscanner: Remove urllib3 DEFAULT_CIPHERS to support urllib3 2.x & Fix mainProgram executable
Date: Mon, 18 May 2026 22:33:31 +0000
Message-ID: <483857.rc3262587231@nixpkgs.nixlore.dev>
In-Reply-To: <483857.patch.e5e48e4e2671@nixpkgs.nixlore.dev>
References: <483857@nixpkgs.nixlore.dev> <483857.patch.e5e48e4e2671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483857#discussion_r3262587231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apachetomcatscanner/package.nix b/pkgs/by-name/ap/apachetomcatscanner/package.nix
> @@ -16,11 +16,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> -  # Posted a PR for discussion upstream that can be followed:
> -  # https://github.com/p0dalirius/ApacheTomcatScanner/pull/32
> -  postPatch = ''
> -    sed -i '/apachetomcatscanner=apachetomcatscanner\.__main__:main/d' setup.py
> -  '';
> +  # Upstream: https://github.com/p0dalirius/ApacheTomcatScanner/issues/29
> +  # (see also https://github.com/p0dalirius/ApacheTomcatScanner/pull/32)
> +  patches = [ ./urllib3-default-ciphers-attributeerror.patch ];

```suggestion
  patches = [
    # fix compatibility with urrlib3 2.x
    ./urllib3-default-ciphers-attributeerror.patch
  ];
```
