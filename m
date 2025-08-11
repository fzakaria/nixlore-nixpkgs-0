From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-airshare: init at 0-unstable-2023-07-11
Date: Mon, 11 Aug 2025 10:14:55 +0000
Message-ID: <430639.rc2266246763@nixpkgs.nixlore.dev>
In-Reply-To: <430639.rc2250021554@nixpkgs.nixlore.dev>
References: <430639@nixpkgs.nixlore.dev> <430639.rc2250021554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430639#discussion_r2266246763
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-airshare/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-airshare/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +     "*.py")
> +  '';
> +
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +    eafPythonDeps =
> +      ps: with ps; [
> +        pillow

```nix
    eafPythonDeps =
      ps:
      with ps;
      (
        [
          qrcode
        ]
        ++ qrcode.optional-dependencies.pil
      );
```

should work

I think this is better because it explains why pil(low) is needed, not using comment, but using **nix code**.  Using nix code means it is checked at eval-time.
