From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truenas-incus-ctl: init at 0.7.7
Date: Tue, 19 May 2026 17:38:52 +0000
Message-ID: <522004.rc3268336724@nixpkgs.nixlore.dev>
In-Reply-To: <522004.patch.a4cd2792c62b@nixpkgs.nixlore.dev>
References: <522004@nixpkgs.nixlore.dev> <522004.patch.a4cd2792c62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522004#discussion_r3268336724
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/truenas-incus-ctl/package.nix b/pkgs/by-name/tr/truenas-incus-ctl/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version
> +  ;
> +  src = fetchFromGitHub {
> +    inherit hash;
> +    owner = "truenas";
> +    repo = "truenas_incus_ctl";
> +    rev = "v${version}";
> +  };

```suggestion
buildGoModule (finalAttrs: {
  pname = "truenas-incus-ctl";
  version = "0.7.7";
  
  src = fetchFromGitHub {
    owner = "truenas";
    repo = "truenas_incus_ctl";
    rev = "v${version}";
    hash = "sha256-F9bTh++yt6heYmkjYSOGXsIyS4s5yIIBS4F44JmIhwc=";
  };
  
  vendorHash = "sha256-4mm28T6nWTe3UvwGJ1S7s09ZSRZjm6TGcTD13vazUa4=";
```

I don't think this `let in` `inherit` pattern is beneficial.
We should just declare the options directly
