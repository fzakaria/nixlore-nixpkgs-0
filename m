From: "Sulfiore" <Sulfiore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ovirt-engine-sdk: init at 4.6.3
Date: Thu, 07 May 2026 14:54:01 +0000
Message-ID: <511731.rc3202375468@nixpkgs.nixlore.dev>
In-Reply-To: <511731.rc3198225439@nixpkgs.nixlore.dev>
References: <511731@nixpkgs.nixlore.dev> <511731.rc3198225439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511731#discussion_r3202375468
X-GitHub-Login: Sulfiore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail "/usr/include/libxml2" "${libxml2.dev}/include/libxml2" \
> +      --replace-fail "libraries=[" "library_dirs=['${libxml2.out}/lib'], libraries=["
> +  '';
> +
> +  # has no tests
> +  doCheck = false;

You're right, but some of them require a server, and there doesn't seem to be a tag for this version so I think I should use the sources on PyPi instead
