From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Tue, 31 Mar 2026 13:18:45 +0000
Message-ID: <505348.rc3015863433@nixpkgs.nixlore.dev>
In-Reply-To: <505348.patch.a8de31c649a8@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev> <505348.patch.a8de31c649a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#discussion_r3015863433
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smux/package.nix b/pkgs/by-name/sm/smux/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    installShellCompletion --zsh completions/_smux
> +
> +    $out/bin/smux man --dir man
> +    installManPage man/*.1
> +    installManPage man/*.5
> +
> +    wrapProgram $out/bin/smux \
> +      --prefix PATH : ${

`postInstall` executes the freshly built `$out/bin/smux` to generate completions/man pages. This breaks cross-compilation (build platform can’t execute host binaries) and will fail for `stdenv.buildPlatform.canExecute stdenv.hostPlatform == false`. Consider guarding only the generation steps with `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)` and moving `wrapProgram` to `postFixup` so the wrapper is still applied for cross builds.
