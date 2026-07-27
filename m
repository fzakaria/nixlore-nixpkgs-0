From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 13:08:15 +0000
Message-ID: <502310.rc3657353797@nixpkgs.nixlore.dev>
In-Reply-To: <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3657353797
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap-text-verifier/package.nix b/pkgs/by-name/li/libcap-text-verifier/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = ./src;
> +
> +  buildInputs = [ libcap ];
> +
> +  doCheck = true;

One last nit:
```suggestion
  doCheck = true;
  passthru.tests = {
    vm = nixosTests.wrappers;
  };
```
This will catch real-world errors.
