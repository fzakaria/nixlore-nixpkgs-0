From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intelli-shell:_0.2.7_=E2=86=92_3.1.0?=
Date: Tue, 23 Sep 2025 16:21:38 +0000
Message-ID: <445490.rc2372854943@nixpkgs.nixlore.dev>
In-Reply-To: <445490.patch.6cd8b9babc59@nixpkgs.nixlore.dev>
References: <445490@nixpkgs.nixlore.dev> <445490.patch.6cd8b9babc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445490#discussion_r2372854943
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
> @@ -38,7 +53,7 @@ rustPlatform.buildRustPackage rec {
>    };

There seems to be some completions available upstream as well, but feel free to ignore if you don't want to deal with it.

```suggestion

postInstall = ''
  installShellCompletion --cmd intelli-shell \
    --bash src/_shell/intelli-shell.bash \
    --zsh src/_shell/intelli-shell.zsh \
    --fish src/_shell/intelli-shell.fish
'';

```

If you apply this patch, you'll have to add `installShellFiles` to `nativeBuildInputs` as well.
