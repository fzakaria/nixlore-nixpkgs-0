From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tldfinder: init at 0.0.2
Date: Sun, 05 Jul 2026 01:29:16 +0000
Message-ID: <538360.rc3524117849@nixpkgs.nixlore.dev>
In-Reply-To: <538360.rc3524009594@nixpkgs.nixlore.dev>
References: <538360@nixpkgs.nixlore.dev> <538360.rc3524009594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538360#discussion_r3524117849
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tldfinder/package.nix b/pkgs/by-name/tl/tldfinder/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-lY9AouIIj2OFBRLeaE/8KdF2siiBTuD8ieWdPZVNI9I=";
> +
> +  ldflags = [ "-s" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

No, same issue as with most other tools from Project Discovery. The tool wants to read the `config.yaml` file which doesn't exist during the build process and this makes the `versionCheckHook` fail.

`xyz -version` works for the PD tools because with the first start `~/.config/xyz` and the configuration files are created.

Perhaps `testers` could work but I haven't checked that.
