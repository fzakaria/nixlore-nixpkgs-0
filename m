From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Mon, 17 Aug 2026 16:23:07 +0000
Message-ID: <551448.rc3797182136@nixpkgs.nixlore.dev>
In-Reply-To: <551448.patch.9cdfa12a6387@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.patch.9cdfa12a6387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3797182136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flame/package.nix b/pkgs/by-name/fl/flame/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    rm -rf $out/lib/flame/client
> +    mkdir -p $out/lib/flame/data
> +    mkdir -p $out/bin
> +    cat > $out/bin/flame <<EOF
> +    #!/bin/sh
> +    exec ${lib.getExe' nodejs "node"} $out/lib/flame/server.js
> +    EOF
> +    chmod +x $out/bin/flame

Please use makeWrapper
