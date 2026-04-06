From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshell: init at 0.0.22
Date: Mon, 06 Apr 2026 06:39:21 +0000
Message-ID: <506365.rc3038228466@nixpkgs.nixlore.dev>
In-Reply-To: <506365.patch.b5f7266a31bf@nixpkgs.nixlore.dev>
References: <506365@nixpkgs.nixlore.dev> <506365.patch.b5f7266a31bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506365#discussion_r3038228466
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
> +    # only build openshell-cli crate
> +    substituteInPlace Cargo.toml \
> +      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli"]'
> +  '';
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

These 2 lines are usually added just before the meta section.
