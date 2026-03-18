From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubiswitch: init at 0.18
Date: Wed, 18 Mar 2026 21:00:50 +0000
Message-ID: <500994.rc2956232447@nixpkgs.nixlore.dev>
In-Reply-To: <500994.rc2954186598@nixpkgs.nixlore.dev>
References: <500994@nixpkgs.nixlore.dev> <500994.rc2954186598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500994#discussion_r2956232447
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubiswitch/package.nix b/pkgs/by-name/yu/yubiswitch/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    mkdir -p "$out/Applications"
> +    cp -R *.app "$out/Applications"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

@Hythera, thanks for the review. I was following, for example, `rectangle`, which is an macOS-only `.app` packages that do not set `meta.mainProgram` attribute.

If we set the attribute as shown below, `nix run` would not find it anyway because it looks in `$out/bin/`, not inside `.app` bundles.

```nix
meta = {
  mainProgram = "yubiswitch";
};
```

The actual executable is located inside the .app bundle with `$out/Applications/yubiswitch.app/Contents/MacOS/yubiswitch` path.

Should I set the `meta.mainProgram` attribute as shown above, @SuperSandro2000?

Please correct me if I misunderstood here.
