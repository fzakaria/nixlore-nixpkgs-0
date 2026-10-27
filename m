From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: 0.1.808-beta -> 0.1.916-beta, build from source
Date: Tue, 27 Oct 2026 20:19:52 +0000
Message-ID: <579264.rc4393683306@nixpkgs.nixlore.dev>
In-Reply-To: <579264.rc4389113179@nixpkgs.nixlore.dev>
References: <579264@nixpkgs.nixlore.dev> <579264.rc4389113179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579264#discussion_r4393683306
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unsloth-desktop/package.nix b/pkgs/by-name/un/unsloth-desktop/package.nix
> @@ -1,51 +1,128 @@
> [...]
> +        --replace-fail 'system_command("/usr/bin/dpkg")' 'system_command("${lib.getExe dpkg}")'
> +
> +      # Exercise the history preservation tests with shells and env from the store.
> +      substituteInPlace studio/src-tauri/src/shell_path.rs \
> +        --replace-fail '["/bin", "/usr/bin", "/usr/local/bin", "/opt/homebrew/bin"]' \
> +          '["${lib.getBin bashInteractive}/bin", "${lib.getBin zsh}/bin"]' \
> +        --replace-fail '.env("PATH", "/usr/bin:/bin")' '.env("PATH", "${lib.getBin coreutils}/bin")'
>      '';

Thanks. I unified `postPatch` and `preCheck`, and added [a comment][1] on why `preBuild` needs to stay as it is.

[1]: https://github.com/tensor5/nixpkgs/blob/ec99edfdcd01cedc2cf2f323ad00f0a0c64beefe/pkgs/by-name/un/unsloth-desktop/package.nix#L104L105
