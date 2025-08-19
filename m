From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Tue, 19 Aug 2025 10:14:25 +0000
Message-ID: <433363.rc2284794225@nixpkgs.nixlore.dev>
In-Reply-To: <433363.rc2273109588@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.rc2273109588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2284794225
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix

Alright [I learned how to get the nix sha256 hash working from this reddit post](https://www.reddit.com/r/NixOS/comments/10ueaev/comment/j7bb19r/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button) by first replacing it like this:
```nix
  src = fetchFromGitHub {
    owner = "GIScience";
    repo = pname;
    tag = "${version}";
    sha256 = lib.fakeHash;
  };
```

I then tried to build it again:
```sh
$ nix-build -A ohsome-planet
these 3 derivations will be built:
  /nix/store/bmr3jcfna82jam6agf9n13pnvs2b5y1j-source.drv
  /nix/store/cx2k628vm1g73w66d9nf6q5b8lsrxff2-ohsome-planet-1.1.0-maven-deps.drv
  /nix/store/d1y9fl00i3531d7pwabi5ddz5f4djyhd-ohsome-planet-1.1.0.drv
building '/nix/store/bmr3jcfna82jam6agf9n13pnvs2b5y1j-source.drv'...

trying https://github.com/GIScience/ohsome-planet/archive/refs/tags/1.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 93660    0 93660    0     0   128k      0 --:--:-- --:--:-- --:--:--  249k
unpacking source archive /private/tmp/nix-build-source.drv-0/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/bmr3jcfna82jam6agf9n13pnvs2b5y1j-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-DFrjYlCwS96wBBiB4Fm9ZfFhgbqSiCfCwCkYfeY105g=
error: 1 dependencies of derivation '/nix/store/d1y9fl00i3531d7pwabi5ddz5f4djyhd-ohsome-planet-1.1.0.drv' failed to build
```

And then I copied the sha256 from the output.

But the same trick does not work for the Maven hash: `mvnHash` and that I did not yet figure out.
