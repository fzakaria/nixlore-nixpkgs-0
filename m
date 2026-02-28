From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-diagrams: init at 0.9.0
Date: Sat, 28 Feb 2026 19:31:39 +0000
Message-ID: <495231.rc2867802160@nixpkgs.nixlore.dev>
In-Reply-To: <495231.patch.13061f1371c6@nixpkgs.nixlore.dev>
References: <495231@nixpkgs.nixlore.dev> <495231.patch.13061f1371c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495231#discussion_r2867802160
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kube-diagrams/package.nix b/pkgs/by-name/ku/kube-diagrams/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace bin/kube-diagrams \
> +      --replace-fail '/usr/bin/env python3' '${pythonEnv}/bin/python'
> +  '';
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
  runHook preInstall
```
