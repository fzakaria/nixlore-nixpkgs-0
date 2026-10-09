From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Fri, 09 Oct 2026 09:58:27 +0000
Message-ID: <558714.rc4228900377@nixpkgs.nixlore.dev>
In-Reply-To: <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev> <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#discussion_r4228900377
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc4/package.nix b/pkgs/by-name/vl/vlc4/package.nix
> @@ -0,0 +1,533 @@
> [...]
> +  dontWrapGApps = true;
> +  dontWrapQtApps = true;
> +
> +  postPatch = ''
> +    echo ${finalAttrs.src.rev} > src/revision.txt
> +    substituteInPlace configure.ac \
> +      --replace-fail "date '+%Y-%m-%d'" \
> +        "echo '${lib.last (lib.splitString "-unstable-" finalAttrs.version)}'"

this may fail silently if the `-unstable-` is dropped? Perhaps save the commit date in `postFetch` before `.git` is removed?
