From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stag-id3: init at 1.0
Date: Mon, 06 Oct 2025 14:44:01 +0000
Message-ID: <449102.rc2406751733@nixpkgs.nixlore.dev>
In-Reply-To: <449102.patch.a6568482d61c@nixpkgs.nixlore.dev>
References: <449102@nixpkgs.nixlore.dev> <449102.patch.a6568482d61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449102#discussion_r2406751733
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stag-id3/package.nix b/pkgs/by-name/st/stag-id3/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp stag $out/bin/stag-id3
> +
> +    mkdir -p $out/man/man1
> +    mv stag.1 $out/man/man1/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D stag $out/bin/stag-id3
    installManPage stag.1
    runHook postInstall
  '';
```
1. `runHook`: phases must remain adjustable
2. using `install` (already present in stdenv) and `installManPage` (from `installShellFiles`) is a bit more compact
