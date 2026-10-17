From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rea: init at 6.5.0
Date: Sat, 17 Oct 2026 17:27:58 +0000
Message-ID: <574658.rc4303726528@nixpkgs.nixlore.dev>
In-Reply-To: <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev> <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658#discussion_r4303726528
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      # Without its platform binary the frida JS binding fails at load time
> +      # with a misleading error; remove it so that frida reports as missing.
> +      rm -rf "$out/lib/node_modules/rea-agents/node_modules/frida"
> +
> +      # Upstream requires ps for Linux owned-process analysis
> +      wrapProgram "$out/bin/rea" --prefix PATH : ${lib.makeBinPath [ procps ]}
> +      wrapProgram "$out/bin/rea-agents" --prefix PATH : ${lib.makeBinPath [ procps ]}
> +    '';

The skill install and completions land here, and the `procps` wrap can stay Linux-only, since nixpkgs' darwin `procps` is heirloom `ps` while upstream expects the system `/bin/ps` on macOS.

```suggestion
    postInstall = ''
      # Without its platform binary the frida JS binding fails at load time
      # with a misleading error; remove it so that frida reports as missing.
      rm -rf "$out/lib/node_modules/rea-agents/node_modules/frida"

      installSkill skills/reverse-engineer-anything rea
    ''
    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
      "$out/bin/rea" completions bash > rea.bash
      "$out/bin/rea" completions fish > rea.fish
      "$out/bin/rea" completions nushell > rea.nu
      "$out/bin/rea" completions zsh > rea.zsh
      installShellCompletion rea.{bash,fish,nu,zsh}
    ''
    + lib.optionalString stdenv.hostPlatform.isLinux ''
      # Upstream requires a procps-compatible ps on PATH for Linux
      # owned-process analysis; macOS uses /bin/ps and its own helpers.
      wrapProgram "$out/bin/rea" --prefix PATH : ${lib.makeBinPath [ procps ]}
      wrapProgram "$out/bin/rea-agents" --prefix PATH : ${lib.makeBinPath [ procps ]}
    '';
```
