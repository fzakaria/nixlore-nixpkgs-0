From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.5 -> 10.0.0, nixos/kmscon: RFC42 treatment
Date: Thu, 21 May 2026 16:54:35 +0000
Message-ID: <520693.rc3282912751@nixpkgs.nixlore.dev>
In-Reply-To: <520693.patch.e1632511d080@nixpkgs.nixlore.dev>
References: <520693@nixpkgs.nixlore.dev> <520693.patch.e1632511d080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520693#discussion_r3282912751
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -80,6 +86,12 @@ stdenv.mkDerivation (finalAttrs: {
>      ./sandbox.patch # Generate system units where they should be (nix store) instead of /etc/systemd/system
>    ];
>  
> +  env.DESTDIR = "/";

```suggestion
  env = {
    PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
    DESTDIR = "/";
  };
```
