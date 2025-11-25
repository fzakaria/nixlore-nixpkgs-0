From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [nixos/config] update default channel option
Date: Tue, 25 Nov 2025 10:24:29 +0000
Message-ID: <464800.rc2559437212@nixpkgs.nixlore.dev>
In-Reply-To: <464800.patch.0f01e16fe035@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev> <464800.patch.0f01e16fe035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800#discussion_r2559437212
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -18,6 +18,17 @@ let
> [...]
>  
> +  channelsFilePlaintext = pkgs.writeTextFile {
> +    name = "plaintext-channels-file";
> +    text = builtins.concatStringsSep "\n" config.system.defaultChannels;
> +  };
> +
> +  channelsFileBase64 = pkgs.runCommand "base64-encode-file" { buildInputs = [ pkgs.basez ]; } ''
> +    base64 --input="${channelsFilePlaintext}" --output="$out"

since it's an executable, it must be in `nativeBuildInputs`
```suggestion
  channelsFileBase64 = pkgs.runCommand "base64-encode-file" { nativeBuildInputs = [ pkgs.basez ]; } ''
    base64 --input="${channelsFilePlaintext}" --output="$out"
```
alternatively, you can use interpolation and that's it
```suggestion
  channelsFileBase64 = pkgs.runCommand "base64-encode-file" { } ''
    ${coreutils}/bin/base64 "${channelsFilePlaintext}" >"$out"
```
btw, why using `basez`, if 1) its upstream is dead and 2) coreutils already provides an executable (note difference in flags: https://man.archlinux.org/man/base64.1)
