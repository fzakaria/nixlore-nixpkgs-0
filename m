From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {gcc9,gcc10,gcc11,gcc12}: drop
Date: Tue, 19 Aug 2025 15:19:58 +0000
Message-ID: <435019.rc2285602039@nixpkgs.nixlore.dev>
In-Reply-To: <435019.rc2285542127@nixpkgs.nixlore.dev>
References: <435019@nixpkgs.nixlore.dev> <435019.rc2285542127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435019#discussion_r2285602039
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17929,7 +17929,7 @@ self: super: with self; {
>        #
>        # We use the nixpkgs' default libstdc++ to stay compatible with other
>        # python modules
> -      stdenv = pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc12Stdenv;
> +      #stdenv = pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc12Stdenv;

This is the TensorFlow source build, which is no longer used as the default TensorFlow package since https://github.com/NixOS/nixpkgs/pull/345658, and is marked broken in https://github.com/NixOS/nixpkgs/pull/434827/commits/3d249fe2978b968f33242849cc5c0289ebf74a46.

However, the package is a significant effort with extensive domain knowledge for building TensorFlow with Nix, and there are WIP pull requests updating it to newer versions of TensorFlow that don’t require all these EOL dependencies. I have opted to leave it in‐tree marked broken in the hopes that it can be revived, commenting out old dependency pins that get removed so the next person to come along to update it can see where they were required. Hopefully, at some point an update will land and we can make it the default again. Commenting out more of it preemptively would be an option, but I opted for the minimal solution. `python3Packages.protobuf4` is the only non‐override pin it still has left after these changes, and it seems like `pulumi` and `ola` reference that one too.
