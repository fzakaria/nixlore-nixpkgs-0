From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] md-viewer: init at 0.3.22
Date: Sat, 31 Oct 2026 21:02:59 +0000
Message-ID: <580081.rc4433283025@nixpkgs.nixlore.dev>
In-Reply-To: <580081@nixpkgs.nixlore.dev>
References: <580081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580081#discussion_r4433283025
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/md-viewer/package.nix b/pkgs/by-name/md/md-viewer/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    libxi
> +    libxrandr
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/md-viewer \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
> +  '';

This works but doesn't feel so good, have you tried alternatives like `autoPatchelfHook`?
