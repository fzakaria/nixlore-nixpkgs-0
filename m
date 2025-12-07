From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 07 Dec 2025 15:52:02 +0000
Message-ID: <468537.rc2596399452@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2596209403@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2596209403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2596399452
X-GitHub-Login: Yarny0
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

Oh yes, I haven't realized that there are libraries that are loaded by sane.  You're right, that's also to my (also limited) knowledge not the domain of bubblewrap.

I'm notifying the maintainers of those packages that inspired you: @jokogr @ryangibb : Maybe you can review the pull request at hand.
