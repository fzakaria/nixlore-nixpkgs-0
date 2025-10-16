From: "cspeardev" <cspeardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vintagestory-server: init at 1.21.5
Date: Thu, 16 Oct 2025 13:52:15 +0000
Message-ID: <452440.rc2436010191@nixpkgs.nixlore.dev>
In-Reply-To: <452440.rc2435899094@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev> <452440.rc2435899094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440#discussion_r2436010191
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory-server/package.nix b/pkgs/by-name/vi/vintagestory-server/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cp -r * $out/
> +
> +    makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/vintagestory-server" --append-flags "$out/VintagestoryServer.dll"
> +
> +    chmod +x $out/bin/vintagestory-server
> +
> +    wrapProgram $out/bin/vintagestory-server \
> +      --prefix PATH : ${lib.makeBinPath [ dotnet-runtime_8 ]}

Your requested change has been implemented, and it looks like having the dotnet runtime in PATH isn't necessary so I have removed that.
