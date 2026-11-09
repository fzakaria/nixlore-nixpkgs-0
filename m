From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init dmemcg booster at 0.1.3
Date: Mon, 09 Nov 2026 20:17:18 +0000
Message-ID: <555970.rc4517500902@nixpkgs.nixlore.dev>
In-Reply-To: <555970.patch.5cf1f8816645@nixpkgs.nixlore.dev>
References: <555970@nixpkgs.nixlore.dev> <555970.patch.5cf1f8816645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555970#discussion_r4517500902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmemcg-booster/package.nix b/pkgs/by-name/dm/dmemcg-booster/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 target/x86_64-unknown-linux-gnu/release/dmemcg-booster "$out/bin/dmemcg-booster"
> +
> +    # Set up systemd services
> +    install -Dm644 dmemcg-booster-system.service "$out/lib/systemd/system/dmemcg-booster-system.service"
> +    install -Dm644 dmemcg-booster-user.service "$out/lib/systemd/user/dmemcg-booster-user.service"
> +  '';
> +  fixupPhase = ''

```suggestion

  postFixup = ''
```
