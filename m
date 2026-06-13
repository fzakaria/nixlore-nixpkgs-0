From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2, support darwin
Date: Sat, 13 Jun 2026 06:08:41 +0000
Message-ID: <531249.rc3407524658@nixpkgs.nixlore.dev>
In-Reply-To: <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev> <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249#discussion_r3407524658
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -50,50 +55,64 @@ let
> [...]
> +
> +          mkdir -p $out/Applications $out/bin
> +          cp -R Charles.app $out/Applications/
> +          cat <<EOF > $out/bin/charles
> +          #!/bin/sh
> +          exec "$out/Applications/Charles.app/Contents/MacOS/Charles" "\$@"
> +          EOF
> +          chmod +x $out/bin/charles

The Darwin branch creates a wrapper script via heredoc with `#!/bin/sh`, which bypasses Nixpkgs’ usual wrapper conventions and ignores the `mainProgram` parameter. Prefer using `makeWrapper` (already in `nativeBuildInputs`) to generate the wrapper (including naming it `$out/bin/${mainProgram}`) and avoid hardcoding `/bin/sh`.
