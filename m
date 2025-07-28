From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] journald-notify-nu: init at 0.1.0
Date: Mon, 28 Jul 2025 14:32:30 +0000
Message-ID: <429102.rc2236744052@nixpkgs.nixlore.dev>
In-Reply-To: <429102.patch.6b3c1c3f5abb@nixpkgs.nixlore.dev>
References: <429102@nixpkgs.nixlore.dev> <429102.patch.6b3c1c3f5abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429102#discussion_r2236744052
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/journald-notify-nu/package.nix b/pkgs/by-name/jo/journald-notify-nu/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +        mkdir -p $out/bin
> +
> +        # Main monitoring script
> +        cat > $out/bin/journald-notify-nu << EOF
> +    #!/usr/bin/env bash
> +    exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod main"
> +    EOF
> +        chmod +x $out/bin/journald-notify-nu

No good.
1. Do not build packages with `/usr/bin/env`, the convention is to hardcode the shebang.
2. Why not make it a Nu script instead, with just 
```nu
use $out/share/journald-notify-nu/mod.nu
mod main
```
in it?
  - Also, we can build Nu scripts too. `pkgs.writers.writeNu` and `pkgs.writers.writeNuBin` exist: https://github.com/NixOS/nixpkgs/blob/a40d734f7c2d69311de893fa456af6a9f654c24f/pkgs/build-support/writers/scripts.nix#L838-L911
