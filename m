From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add hardware transcode options to module
Date: Fri, 14 Nov 2025 19:45:27 +0000
Message-ID: <457987.rc2528744651@nixpkgs.nixlore.dev>
In-Reply-To: <457987.rc2524604824@nixpkgs.nixlore.dev>
References: <457987@nixpkgs.nixlore.dev> <457987.rc2524604824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457987#discussion_r2528744651
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
> @@ -35,6 +57,21 @@
> [...]
> +          machineWithTranscoding.wait_for_open_port(8096)
> +          machineWithTranscoding.wait_until_succeeds("journalctl --since -1m --unit jellyfin --grep 'Startup complete'")
> +
> +          # Check configuration files are generated
> +          machineWithTranscoding.succeed("test -f /etc/jellyfin/encoding.xml")
> +          machineWithTranscoding.succeed("grep '<HardwareAccelerationType>vaapi</HardwareAccelerationType>' /etc/jellyfin/encoding.xml")
> +          machineWithTranscoding.succeed("grep '<EncodingThreadCount>4</EncodingThreadCount>' /etc/jellyfin/encoding.xml")
> +          machineWithTranscoding.succeed("grep '<EnableTonemapping>false</EnableTonemapping>' /etc/jellyfin/encoding.xml")

ah, i meant to do `-q` so the return code is dependent on the result of the grep command.
