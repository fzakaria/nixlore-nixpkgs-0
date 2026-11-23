From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-meet: init at 1.0.14
Date: Mon, 23 Nov 2026 09:42:11 +0000
Message-ID: <590963.rc4664034588@nixpkgs.nixlore.dev>
In-Reply-To: <590963.patch.d1fad9a738cb@nixpkgs.nixlore.dev>
References: <590963@nixpkgs.nixlore.dev> <590963.patch.d1fad9a738cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590963#discussion_r4664034588
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-meet/package.nix b/pkgs/by-name/pr/proton-meet/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  nix-update-script,
> +  electron,
> +  zip,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "proton-meet";
> +  version = "1.0.14";

nixpkgs-vet is failing because new packages need these:

```suggestion
  version = "1.0.14";

  strictDeps = true;
  __structuredAttrs = true;
```

I checked locally that `./ci/nixpkgs-vet.sh master` passes with this applied and the package still evaluates. I didn't do a full build though.
