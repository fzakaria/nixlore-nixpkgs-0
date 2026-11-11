From: "janvhs" <janvhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mg-troglobit: init at 4.6
Date: Wed, 11 Nov 2026 20:29:57 +0000
Message-ID: <582150.rc4542935083@nixpkgs.nixlore.dev>
In-Reply-To: <582150.patch.31cc931e8b6f@nixpkgs.nixlore.dev>
References: <582150@nixpkgs.nixlore.dev> <582150.patch.31cc931e8b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582150#discussion_r4542935083
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mg-troglobit/package.nix b/pkgs/by-name/mg/mg-troglobit/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  enableParallelBuilding = true;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

```suggestion

  postPatch = ''
    substituteInPlace src/buffer.c \
      --replace-fail '"/usr/bin/diff"' '"${lib.getExe' diffutils "diff"}"'
  '';

  postInstall = ''
    wrapProgram $out/bin/mg \
      --prefix PATH : ${
        lib.makeBinPath [
          coreutils
          gzip
        ]
      }
  '';
```

The path of `diff` is hard-coded via `#define DIFFTOOL "/usr/bin/diff"`, so that needs patching.

Furthermore, I'd turn this program into a wrapper, because of the following:

- Not having `gunzip` on `${PATH}` results in a strange behaviour, where opening a gzip compressed file results in an empty buffer without showing an error. To me this is a missing runtime dependency.
- The output of `ls -al` is parsed in `src/dired.c`, so I'd make sure the GNU variant is on `${PATH}`, because that's mostly the expected default. However that it can break is an assumption and I didn't test with busybox.
