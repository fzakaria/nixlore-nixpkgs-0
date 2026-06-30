From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supmover: init at 2.5.1
Date: Tue, 30 Jun 2026 19:03:34 +0000
Message-ID: <533311.rc3501197002@nixpkgs.nixlore.dev>
In-Reply-To: <533311.patch.84e5e98892d9@nixpkgs.nixlore.dev>
References: <533311@nixpkgs.nixlore.dev> <533311.patch.84e5e98892d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533311#discussion_r3501197002
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supmover/package.nix b/pkgs/by-name/su/supmover/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "SupMover";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-AqxmCl3BH9+QpGyB/rMpuafhEDaIHHNy1gHOqlal1Fw=";
> +  };
> +
> +  installPhase = ''
> +    install -Dm755 supmover $out/bin/supmover
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    install -Dm755 supmover $out/bin/supmover

    runHook postInstall
  '';
```
Also the commit message must be changed (see edited PR title)
