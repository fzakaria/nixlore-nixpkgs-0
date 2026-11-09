From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init dmemcg booster at 0.1.3
Date: Mon, 09 Nov 2026 20:17:33 +0000
Message-ID: <555970.rc4517503338@nixpkgs.nixlore.dev>
In-Reply-To: <555970.patch.5cf1f8816645@nixpkgs.nixlore.dev>
References: <555970@nixpkgs.nixlore.dev> <555970.patch.5cf1f8816645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555970#discussion_r4517503338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmemcg-booster/package.nix b/pkgs/by-name/dm/dmemcg-booster/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    install -Dm644 dmemcg-booster-user.service "$out/lib/systemd/user/dmemcg-booster-user.service"
> +  '';
> +  fixupPhase = ''
> +    substituteInPlace $out/lib/systemd/system/dmemcg-booster-system.service \
> +      --replace-fail "/usr/bin/dmemcg-booster" "$out/bin/dmemcg-booster"
> +    substituteInPlace $out/lib/systemd/user/dmemcg-booster-user.service \
> +      --replace-fail "/usr/bin/dmemcg-booster" "$out/bin/dmemcg-booster"
> +  '';

```suggestion
    substituteInPlace $out/lib/systemd/{system/dmemcg-booster-system.service,user/dmemcg-booster-user.service} \
      --replace-fail "/usr/bin/dmemcg-booster" "$out/bin/dmemcg-booster"
  '';
```
