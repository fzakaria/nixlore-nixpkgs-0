From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SML/NJ 2026.1
Date: Thu, 21 May 2026 20:25:31 +0000
Message-ID: <514732.rc3284115124@nixpkgs.nixlore.dev>
In-Reply-To: <514732.patch.cd720d421fbb@nixpkgs.nixlore.dev>
References: <514732@nixpkgs.nixlore.dev> <514732.patch.cd720d421fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514732#discussion_r3284115124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smlnj-legacy/package.nix b/pkgs/by-name/sm/smlnj-legacy/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  arch = if stdenv.hostPlatform.is64bit then "64" else "32";
> +
> +  hashes = builtins.fromJSON (builtins.readFile ./hashes-legacy.json);
> +
> +  fetchSource =
> +    name:
> +    fetchurl {
> +      url = "${baseurl}/${name}";

```suggestion
      url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/${name}";
```
we only use this once
