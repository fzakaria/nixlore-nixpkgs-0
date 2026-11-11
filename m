From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov-cli: init at 0.5.3
Date: Wed, 11 Nov 2026 12:11:49 +0000
Message-ID: <584587.rc4537702395@nixpkgs.nixlore.dev>
In-Reply-To: <584587.patch.144729e93f06@nixpkgs.nixlore.dev>
References: <584587@nixpkgs.nixlore.dev> <584587.patch.144729e93f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584587#discussion_r4537702395
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ov-cli/package.nix b/pkgs/by-name/ov/ov-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^v([0-9.]+)$"
> +    ];

What's the need for this? I'd expect (and a quick check confirms) `nix-update-script` will find the correct versions without these arguments.
