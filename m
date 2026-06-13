From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tikz-uml: init at 2.0a
Date: Sat, 13 Jun 2026 13:37:31 +0000
Message-ID: <523436.rc3408028833@nixpkgs.nixlore.dev>
In-Reply-To: <523436.patch.74fecfad8818@nixpkgs.nixlore.dev>
References: <523436@nixpkgs.nixlore.dev> <523436.patch.74fecfad8818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523436#discussion_r3408028833
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tikz-uml/package.nix b/pkgs/by-name/ti/tikz-uml/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    owner = "tikzuml";
> +    repo = "tikzuml";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-eSD5wbL7jWCt4Pv8XBXcPqBPFmwdRIeIaZ0iex18sZo=";
> +  };
> +
> +  # https://tikzuml.pages.math.cnrs.fr/userguide/requirements.html
> +  passthru.tlDeps = with texlive; [

We just did a last minute change before 26.05... could you please turn this into a function, i.e.
```suggestion
  passthru.tlDeps = ps: with ps; [
```
