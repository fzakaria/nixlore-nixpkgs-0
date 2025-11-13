From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add hardware transcode options to module
Date: Thu, 13 Nov 2025 19:00:13 +0000
Message-ID: <457987.rc2524604824@nixpkgs.nixlore.dev>
In-Reply-To: <457987.patch.5c13ef0f43af@nixpkgs.nixlore.dev>
References: <457987@nixpkgs.nixlore.dev> <457987.patch.5c13ef0f43af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457987#discussion_r2524604824
X-GitHub-Login: shelvacu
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

This isn't testing very much. It makes sure that `/etc/jellyfin/encoding.xml` exists, and has some of the contents we expect. This test would succeed even if `encoding.xml` was copied to the wrong place, or had bad syntax.

I would prefer something that looks for confirmation (probably in the logs or in an api response) that jellyfin thinks hardware acceleration is working. The ideal would be convincing jellyfin to actually run a small transcode, but that may be very difficult to do in a testing VM
