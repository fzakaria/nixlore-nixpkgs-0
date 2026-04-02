From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: keyutils (fixes #505869)
Date: Thu, 02 Apr 2026 01:31:48 +0000
Message-ID: <505874.rc3025431397@nixpkgs.nixlore.dev>
In-Reply-To: <505874.patch.45d3b4607618@nixpkgs.nixlore.dev>
References: <505874@nixpkgs.nixlore.dev> <505874.patch.45d3b4607618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505874#discussion_r3025431397
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-tpm-agent/package.nix b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
> @@ -24,6 +25,7 @@ buildGoModule (finalAttrs: {
>  
>    buildInputs = [
>      openssl
> +    keyutils
>    ];

Adding `keyutils` to `buildInputs` alone typically won’t make `keyctl` available at runtime for `ssh-tpm-agent` (the Go binary won’t reference the `keyutils` store path, and systemd/user shells may not have it on `PATH`). To actually fix the missing `keyctl` dependency, wrap `ssh-tpm-agent` (e.g., via `makeWrapper` + `postInstall` with `--prefix PATH : ${lib.makeBinPath [ keyutils ]}`) or otherwise ensure `keyutils` ends up in the runtime closure and `PATH`.
