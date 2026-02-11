From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo-free: 2.4.3 and ocamlPackages.ocplib-simplex: 0.4.1
Date: Wed, 11 Feb 2026 16:43:42 +0000
Message-ID: <488760.rc2794337880@nixpkgs.nixlore.dev>
In-Reply-To: <488760.patch.a01950e1c6a6@nixpkgs.nixlore.dev>
References: <488760@nixpkgs.nixlore.dev> <488760.patch.a01950e1c6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488760#discussion_r2794337880
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-ergo-free/package.nix b/pkgs/by-name/al/alt-ergo-free/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-ksVP9HH9pY+T6Es/wgC9pGd805AGw1e1vgfVlNGCXG8=";
> +  };
> +
> +  nativeBuildInputs = [ ocamlPackages.menhir ];
> +
> +  sourceRoot = ".";
> +
> +  propagatedBuildInputs = with ocamlPackages; [

```suggestion
  buildInputs = with ocamlPackages; [
```

No need to propagate these dependencies (they are statically linked to the alt-ergo binary).
