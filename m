From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imapsync: 2.290 -> 2.314
Date: Mon, 29 Dec 2025 15:32:19 +0000
Message-ID: <471264.rc2651219704@nixpkgs.nixlore.dev>
In-Reply-To: <471264.rc2649892390@nixpkgs.nixlore.dev>
References: <471264@nixpkgs.nixlore.dev> <471264.rc2649892390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471264#discussion_r2651219704
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16601,6 +16601,52 @@ with self;
>      };
>    };
>  
> +  HTTPDaemonSSL = buildPerlPackage {
> +    pname = "HTTP-Daemon-SSL";
> +    version = "1.05-01-5";
> +    src = fetchurl {
> +      url = "https://salsa.debian.org/perl-team/modules/packages/libhttp-daemon-ssl-perl/-/archive/debian/1.05-01-5/libhttp-daemon-ssl-perl-debian-1.05-01-5.tar.gz";

I agree that the tarball should probably be fetched from CPAN rather than debian, there doesn't seem to be any changes in the debian tarball except for the `debian/` directory:

```
diff -ur HTTP-Daemon-SSL-1.05_01 libhttp-daemon-ssl-perl-debian-1.05-01-5                                                                                                               
Only in libhttp-daemon-ssl-perl-debian-1.05-01-5: debian
```
