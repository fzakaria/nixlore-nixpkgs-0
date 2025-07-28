From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.9
Date: Mon, 28 Jul 2025 13:13:58 +0000
Message-ID: <426830.rc2236409771@nixpkgs.nixlore.dev>
In-Reply-To: <426830.patch.6b78cd27f2ec@nixpkgs.nixlore.dev>
References: <426830@nixpkgs.nixlore.dev> <426830.patch.6b78cd27f2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426830#discussion_r2236409771
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  nativeCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";
> +  # HOME is required for `cppman --version` to work
> +  preVersionCheck = ''
> +    HOME=/tmp
> +  '';

If this actually needs to be a writeable directory, adding `writableTmpDirAsHomeHook` to `nativeCheckInputs` might be an alternative.
