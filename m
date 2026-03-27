From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix build by relaxing wand dependency
Date: Fri, 27 Mar 2026 14:54:13 +0000
Message-ID: <503253.rc3001477002@nixpkgs.nixlore.dev>
In-Reply-To: <503253.patch.921aa794bfdb@nixpkgs.nixlore.dev>
References: <503253@nixpkgs.nixlore.dev> <503253.patch.921aa794bfdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503253#discussion_r3001477002
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
> @@ -4,9 +4,27 @@
> [...]
> +            tag = version;
> +            hash = "sha256-WEVExbo8jLhV5Mf3WX4YM8YPeapdtPOc3EJbpbtIq14=";
> +          };
> +        });
> +      }
> +    );
> +  };
> +in

A smaller diff can be achieved with:

```suggestion

  python3Packages = py.pkgs;
in
```
