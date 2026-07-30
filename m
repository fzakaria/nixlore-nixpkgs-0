From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder-tools: init at 0-unstable-2026-06-09
Date: Thu, 30 Jul 2026 16:28:55 +0000
Message-ID: <544735.rc3684470143@nixpkgs.nixlore.dev>
In-Reply-To: <544735.rc3683193871@nixpkgs.nixlore.dev>
References: <544735@nixpkgs.nixlore.dev> <544735.rc3683193871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544735#discussion_r3684470143
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-deno-generator.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-deno-generator.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/lib/flatpak-deno-generator
> +    cat << EOF > $out/bin/flatpak-deno-generator
> +    #!${runtimeShell}
> +    ${lib.getExe deno} -RN -W=. $out/lib/flatpak-deno-generator/src/main.ts "\$@"
> +    EOF

Didn't really think about using the wrapper like that. I'll try that out.
