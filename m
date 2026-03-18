From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dovecot: init at 2.4.2
Date: Wed, 18 Mar 2026 08:59:53 +0000
Message-ID: <500892.rc2951887701@nixpkgs.nixlore.dev>
In-Reply-To: <500892.patch.42cc3e0d54a2@nixpkgs.nixlore.dev>
References: <500892@nixpkgs.nixlore.dev> <500892.patch.42cc3e0d54a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500892#discussion_r2951887701
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8098,6 +8098,18 @@ with pkgs;
> [...]
> +  dovecot_2_3 = dovecot;
> +  dovecot_2_4 = callPackage ../by-name/do/dovecot/2.4.nix { };
> +  dovecot = callPackage ../by-name/do/dovecot/package.nix {
> +    dovecot_pigeonhole = dovecot_pigeonhole_0_5;
> +  };
> +
> +  dovecot_pigeonhole_0_5 = dovecot_pigeonhole;
> +  dovecot_pigeonhole_2_4 = callPackage ../by-name/do/dovecot_pigeonhole/2.4.nix { };

```suggestion
  dovecot_pigeonhole_2_4 = callPackage ../by-name/do/dovecot_pigeonhole/2.4.nix {
    dovecot = dovecot_2_4;
  };
```

That should fix your build failure.
