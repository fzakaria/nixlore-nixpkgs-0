From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Fri, 24 Jul 2026 08:21:13 +0000
Message-ID: <545150.c5067712443@nixpkgs.nixlore.dev>
In-Reply-To: <545150@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#issuecomment-5067712443
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But more so thinking, does your solution avoid the key being in the final file?
> If not, couldn't the secret value be referenced differently rather than though a file path?

[Sops-nix](https://github.com/mic92/sops-nix) allows you to store secrets encrypted in git and reference them in a NixOS module without them being added to the nix store. The way it does this is by providing a stable path to the final (decrypted) secret, e.g., `config.sops.secrets."qbittorrent/api-key".path`. This path does not exist at evaluation time. The secret is decrypted and placed in that path at activation time.

The usual way this would be handled is using the [environmentFile](https://search.nixos.org/options?channel=26.05&query=environmentFile&type=options) systemd option, where you would point that option to the runtime path where sops will decrypt environment variables to. Sadly, qBittorrent does not provide a way to load the API key from an env var.
