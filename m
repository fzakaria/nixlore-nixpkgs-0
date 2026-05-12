From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Tue, 12 May 2026 14:09:26 +0000
Message-ID: <514876.rc3227077300@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3226792991@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3226792991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3227077300
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,272 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  strictDeps = true;
> +
> +  sourceRoot = "${finalAttrs.src.name}/M2";
> +
> +  postPatch = ''
> +    sed -i 's/AC_SUBST(REL,.*uname -r.*)/AC_SUBST(REL,"")/' configure.ac

The line we are messing with won't get hit by this `--replace-fail`: https://github.com/Macaulay2/M2/blob/c6aff10750a8b8a7e221f04c72d3d8b90c902ea9/M2/configure.ac#L80

Would vendoring a patch be preferable to using `sed` like this?
