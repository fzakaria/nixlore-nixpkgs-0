From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.9
Date: Tue, 22 Jul 2025 03:27:29 +0000
Message-ID: <426830.rc2220941180@nixpkgs.nixlore.dev>
In-Reply-To: <426830.rc2219913427@nixpkgs.nixlore.dev>
References: <426830@nixpkgs.nixlore.dev> <426830.rc2219913427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426830#discussion_r2220941180
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # cppman pins all dependency versions via requirements.txt as install_requires, causing this check to fail.
> +  dontCheckRuntimeDeps = true;
> +
> +  pythonImportsCheck = [
> +    "cppman"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

Thanks for the review! These are just some simple tests to check if there is major format changes in <https://cplusplus.com> and <https://en.cppreference.com>, since it requires network access, I don't think it will work in nixpkgs build env.

https://github.com/aitjcize/cppman/blob/77b48da5f52d4105e2bc6a860f2c5cfaeadda01a/cppman/formatter/cplusplus.py#L223-L229

https://github.com/aitjcize/cppman/blob/77b48da5f52d4105e2bc6a860f2c5cfaeadda01a/cppman/formatter/cppreference.py#L320-L325
