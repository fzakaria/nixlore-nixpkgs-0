From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Tue, 16 Jun 2026 18:49:26 +0000
Message-ID: <530138.rc3423219302@nixpkgs.nixlore.dev>
In-Reply-To: <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3423219302
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ writableTmpDirAsHomeHook ];
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    # installCheck runs without a Secret Service backend in the Nix sandbox.
> +    PROTON_DRIVE_UNSAFE_SECRETS=1 $out/bin/proton-drive version | grep -F "external-drive-proton_drive_cli@${finalAttrs.version}"

Just wondering, would it be possible and nice to use [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) here?
