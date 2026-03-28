From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Sat, 28 Mar 2026 20:25:10 +0000
Message-ID: <503451.rc3005279497@nixpkgs.nixlore.dev>
In-Reply-To: <503451.rc3004474066@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.rc3004474066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3005279497
X-GitHub-Login: eleinah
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

I'm not sure we want to directly call `bwrap`. Unless bubblewrap is in the user's shell or system packages, the binary fails to open.

https://github.com/user-attachments/assets/03ab7fe2-b3f8-4369-877f-f90ff1bd72e0

If I enter a nix shell with bubblewrap, this works no problem
