From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truenas-incus-ctl: init at 0.7.7
Date: Tue, 19 May 2026 18:09:52 +0000
Message-ID: <522004.rc3268522305@nixpkgs.nixlore.dev>
In-Reply-To: <522004.patch.a4cd2792c62b@nixpkgs.nixlore.dev>
References: <522004@nixpkgs.nixlore.dev> <522004.patch.a4cd2792c62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522004#discussion_r3268522305
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/truenas-incus-ctl/package.nix b/pkgs/by-name/tr/truenas-incus-ctl/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "truenas-incus-ctl";
> +  version = "0.7.7";
> +  
> +  src = fetchFromGitHub {
> +    owner = "truenas";
> +    repo = "truenas_incus_ctl";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
My bad, this should be called from `finalAttrs`
