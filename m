From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Sat, 28 Nov 2026 05:30:11 +0000
Message-ID: <581037.rc4725675256@nixpkgs.nixlore.dev>
In-Reply-To: <581037.rc4724403654@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev> <581037.rc4724403654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#discussion_r4725675256
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomm/package.nix b/pkgs/by-name/no/nomm/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 src/nomm/shenanigans.yaml $out/bin/shenanigans.yaml
> +    install -Dm644 release_bites.yaml $out/bin/release_bites.yaml

I found it cleaner to put these next to `site-packages` so they can be accessed (kind of weird but that's how it's accessed): https://github.com/RoGreat/nur-packages/blob/dc57b6f9b3fb2ff7e1f6f07d424d93900901ac58/pkgs/stable/nomm/package.nix#L70-L73

```bash
      # Other files (shenanigans)
      install -d $out/share/nomm
      cp src/nomm/*.yaml $out/${python3Packages.python.sitePackages}/..
      cp release_bites.yaml $out/${python3Packages.python.sitePackages}/..
```

Would be nice if `pyproject` was better at linux installations...
