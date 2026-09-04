From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Fri, 04 Sep 2026 06:39:49 +0000
Message-ID: <557438.rc3931536626@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3931536626
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    '';
> +  });
> +
> +  vendorHash = "sha256-fbqCCmSPfjtwyUituQ/wXvsm6Xs6QyJjvKOlpuPkr3w=";
> +
> +  buildInputs = [ ffmpeg ];
> +  nativeBuildInputs = [ makeWrapper ];
> +

```suggestion
  nativeCheckInputs = [ git writableTmpDirAsHomeHook ];

```

Most of the tests are failing because the database cannot be created in `$HOME` - it looks like `go test` actually adheres to `$TMPDIR` by default - so they're fixed by adding `writableTmpDirAsHomeHook`.

There are also three tests for the `commitmsgcheck` executable that are fixed by adding `git`. We could also just disable those tests instead, since I think that program is only used as a git hook during development. 

The only tests that fail after this are `TestSanitizeMessagePreservesSavePathFieldOnly` and `TestOperationLoggerUsesRootSinkWithoutMutatingRootThreshold`. I'm not sure why.
