From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: remove runc from the default extraRuntimes list
Date: Mon, 12 Oct 2026 05:54:40 +0000
Message-ID: <506856.rc4245035355@nixpkgs.nixlore.dev>
In-Reply-To: <506856.patch.5dac5d6fbcb8@nixpkgs.nixlore.dev>
References: <506856@nixpkgs.nixlore.dev> <506856.patch.5dac5d6fbcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506856#discussion_r4245035355
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -122,8 +122,7 @@ in
>      extraRuntimes = mkOption {
>        type = with types; listOf package;
>        # keep the default in sync with the podman package
> -      default = lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.runc ];
> -      defaultText = lib.literalExpression "lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.runc ]";
> +      default = [ ];

This is a user-visible change, so I think it needs an entry in `nixos/doc/manual/release-notes/rl-2611.section.md`.

On NixOS, podman only looks for runc in its own helpers directory (`hardcode-paths.patch` replaces the runc search paths with `@bin_path@/bin/runc`), so adding runc to `environment.systemPackages` doesn't bring it back. After this change:

- `podman run --runtime=runc` (directly or via `oci-containers` `extraOptions`) fails with `requested OCI runtime runc is not available`.
- `virtualisation.containers.containersConf.settings.engine.runtime = "runc"` makes every podman command fail with `default OCI runtime "runc" not found`.
- Existing containers created with runc fail to start/stop/rm with `runtime runc is missing`.

The note should point to `virtualisation.podman.extraRuntimes = [ pkgs.runc ];` to keep the previous behaviour.
