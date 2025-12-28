From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agevault: init at 1.1.1
Date: Sun, 28 Dec 2025 08:44:30 +0000
Message-ID: <459756.rc2649564090@nixpkgs.nixlore.dev>
In-Reply-To: <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
References: <459756@nixpkgs.nixlore.dev> <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459756#discussion_r2649564090
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  vendorHash = "sha256-jiSYg4+RLzezW1D1kWxmNoEn0rlbXRzU3BsK16aP0tw=";
> +  doCheck = true;
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/agevault --help > /dev/null
> +    runHook postInstallCheck
> +  '';

I think the installCheckPhase can be simplified to:
```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
```
