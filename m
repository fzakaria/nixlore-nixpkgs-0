From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Sat, 28 Mar 2026 22:27:19 +0000
Message-ID: <503451.rc3005405534@nixpkgs.nixlore.dev>
In-Reply-To: <503451.rc3004474066@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.rc3004474066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3005405534
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      wrapper = writeShellScript "bitwig-studio" ''
> +        set -e
> +
> +        TMPDIR=$(mktemp --directory)
> +        cp -r ${bitwig-studio6-unwrapped}/libexec/resources/VampTransforms $TMPDIR
> +        chmod -R u+w $TMPDIR/VampTransforms
> +
> +        ${lib.getExe bubblewrap} \

My bad, I thought bwrap was called during `installPhase` and didn't realize that was just a binding of a script that gets installed.  Please see my new review.
