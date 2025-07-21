From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 21:30:27 +0000
Message-ID: <427071.rc2220391008@nixpkgs.nixlore.dev>
In-Reply-To: <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220391008
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +  # Pike uses a custom build system
> +  preConfigure = ''
> +    patchShebangs .
> +    cd src
> +
> +    # Set RUNPIKE to use our bootstrap Pike
> +    export RUNPIKE="${pike-bootstrap}/bin/pike"
> +    export PIKE="${pike-bootstrap}/bin/pike"

I think this can be set as such:

```nix
env = {
  RUNPIKE = "${pike-bootstrap}/bin/pike";
  PIKE = "${pike-bootstrap}/bin/pike";
};
```
