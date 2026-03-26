From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Thu, 26 Mar 2026 05:57:46 +0000
Message-ID: <503451.rc2992660234@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r2992660234
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    let
> +      wrapper = writeShellScript "bitwig-studio" ''
> +        set -e
> +
> +        echo "Creating temporary directory"
> +        TMPDIR=$(${mktemp}/bin/mktemp --directory)
> +        echo "Temporary directory: $TMPDIR"
> +        echo "Copying default Vamp Plugin settings"

These logs seem a bit verbose to me.  They are useful for debugging, but I think you should remove them afterwords.
