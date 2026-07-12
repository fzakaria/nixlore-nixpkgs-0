From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tork: init at 0.5.0
Date: Sun, 12 Jul 2026 17:48:55 +0000
Message-ID: <540992.rc3566803472@nixpkgs.nixlore.dev>
In-Reply-To: <540992.patch.b4aa41f868d8@nixpkgs.nixlore.dev>
References: <540992@nixpkgs.nixlore.dev> <540992.patch.b4aa41f868d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540992#discussion_r3566803472
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tork/package.nix b/pkgs/by-name/to/tork/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  # Nix builds with HOME=/homeless-shelter. A few integration-style tests create
> +  # an isolated tork config, which derives its default download directory from
> +  # HOME, so give the check phase a writable private home instead.
> +  preCheck = ''
> +    export HOME="$TMPDIR/home"
> +    mkdir -p "$HOME"
> +  '';

```suggestion
  # Tests need writable home dir.
  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
```

Use `writableTmpDirAsHomeHook`.
