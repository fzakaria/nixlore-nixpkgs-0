From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/fish: test nixos-env-preinit.fish
Date: Fri, 02 Jan 2026 03:05:24 +0000
Message-ID: <476081.rc2656768897@nixpkgs.nixlore.dev>
In-Reply-To: <476081.patch.a19a1fa394be@nixpkgs.nixlore.dev>
References: <476081@nixpkgs.nixlore.dev> <476081.patch.a19a1fa394be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476081#discussion_r2656768897
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
> @@ -24,6 +24,10 @@
>        machine.succeed(
>            "fish -ic 'echo $fish_complete_path' | grep -q '/share/fish/vendor_completions.d /etc/fish/generated_completions /root/.cache/fish/generated_completions$'"
>        )
> +      machine.wait_for_file("/etc/fish/nixos-env-preinit.fish")
> +      machine.succeed(
> +          "env -u __NIXOS_SET_ENVIRONMENT_DONE fish -lic 'set -q __NIXOS_SET_ENVIRONMENT_DONE'"

Do we really want `-i` here? IIRC preinit runs in noninteractive shells too.
