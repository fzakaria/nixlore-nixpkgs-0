From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Mon, 15 Dec 2025 14:19:21 +0000
Message-ID: <468537.rc2619628964@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2596209403@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2596209403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2619628964
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +      mkdir -p $out/opt/smfp-common/scanner/.usedby/
> +      cp -r . $out
> +    '';
> +  });
> +
> +  # Contains a fopen() wrapper for finding the firmware package
> +  wrapperLibName = "libsane-smfp-wrapper.so";
> +  wrapperLib = stdenv.mkDerivation {

> I'm notifying the maintainers of those packages that inspired you: @jokogr @RyanGibb : Maybe you can review the pull request at hand.

I'm afraid I don't have time to do an in-depth review, but I ended up using the same style of wrapper for the same reason. More context is at https://discourse.nixos.org/t/writing-derivation-for-binary-driver-that-accesses-hard-coded-paths-in-the-fhs/22969/
