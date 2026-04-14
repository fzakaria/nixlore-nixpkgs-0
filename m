From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-switch: init at 5.3.0
Date: Tue, 14 Apr 2026 06:58:53 +0000
Message-ID: <508555.rc3077637445@nixpkgs.nixlore.dev>
In-Reply-To: <508555.patch.9cf19b255f3e@nixpkgs.nixlore.dev>
References: <508555@nixpkgs.nixlore.dev> <508555.patch.9cf19b255f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508555#discussion_r3077637445
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # /usr/bin/env shebang, which is unavailable in pure Nix sandboxes.
> +  checkFlags = [
> +    "--skip=install_script_requires_force_for_non_tty_overwrite"
> +    "--skip=install_script_force_overwrites_and_warns_about_shadowed_path"
> +    "--skip=install_script_supports_linux_glibc_override"
> +    "--skip=install_script_falls_back_to_glibc_when_musl_download_fails"
> +  ];
> +

Would it be possible to add a simple `installCheck` (e.g., `versionCheckHook`) to this package?
