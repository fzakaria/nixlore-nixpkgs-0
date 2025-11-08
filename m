From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceshelf: update 0-unstable-2019-07-03 -> 0-unstable-2025-06-30
Date: Sat, 08 Nov 2025 21:56:20 +0000
Message-ID: <459723.rc2507247372@nixpkgs.nixlore.dev>
In-Reply-To: <459723.rc2507121803@nixpkgs.nixlore.dev>
References: <459723@nixpkgs.nixlore.dev> <459723.rc2507121803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459723#discussion_r2507247372
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/iceshelf/package.nix b/pkgs/by-name/ic/iceshelf/package.nix
> @@ -3,31 +3,34 @@
> [...]
> +    rev = "5380c49e3f7f3df04b61a494b2d94db2f2c65e25";
> +    sha256 = "09bbjlkb9kvsb5hrnm36gcgjw5rwchvyq4dza9jazsf6l5gmj8l6";
>    };
>  
>    propagatedBuildInputs = [
>      git
>      awscli
> +    par2cmdline

> To clarify, you mean doing something like this?
> 
> ```nix
> postPatch = ''
>   substituteInPlace modules/providers/sftp.py \
>     --replace-fail "sshpass" "${sshpass}/bin/sshpass" \
>     --replace-fail "sftp" "${openssh}/bin/sftp"
> '';
> ```

yes, but include more context around those, such as `cmd = ['aws'` or `Popen('aws'` to be more careful

> Should this also be done for awscli [s3.py](https://github.com/mrworf/iceshelf/blob/5380c49e3f7f3df04b61a494b2d94db2f2c65e25/modules/providers/s3.py#L26) [aws.py](https://github.com/mrworf/iceshelf/blob/5380c49e3f7f3df04b61a494b2d94db2f2c65e25/modules/aws.py#L340)?

obviously, my list of links was non-exhaustive

> What should I do for [Glacier](https://github.com/mrworf/iceshelf/blob/5380c49e3f7f3df04b61a494b2d94db2f2c65e25/modules/glacier.py#L40), this depends on some other cli tool that provides `glacier-cmd` that isn't available in nixpkgs

that's unfortunate 😕 let's skip this one then
