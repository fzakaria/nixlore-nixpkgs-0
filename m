From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vintagestory-server: init at 1.21.5
Date: Thu, 16 Oct 2025 03:18:37 +0000
Message-ID: <452440.rc2434445653@nixpkgs.nixlore.dev>
In-Reply-To: <452440.patch.cb6b2cba026a@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev> <452440.patch.cb6b2cba026a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440#discussion_r2434445653
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
> @@ -0,0 +1,47 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -r * $out/
> +
> +    cat <<EOF > $out/bin/vintagestory-server
> +    #!/usr/bin/env bash
> +    cd "$out"
> +    exec dotnet VintagestoryServer.dll "\$@"
> +    EOF

```suggestion
    makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/vintagestory-server" ...
```
