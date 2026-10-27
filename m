From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/podman: `virtualisation.podman.defaultNetwork.settings` written to a path podman no longer reads
Date: Tue, 27 Oct 2026 11:32:37 +0000
Message-ID: <574549.c6440845616@nixpkgs.nixlore.dev>
In-Reply-To: <574549@nixpkgs.nixlore.dev>
References: <574549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574549#issuecomment-6440845616
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the containers created by `virtualisation.oci-containers` run as regular rootful containers.

The defaultNetwork option is only for configuring the rootful default network.
For rootless containers the config lives in `~/.local/share/containers/storage/networks/podman.json` which is out of scope for NixOS, configuring that would be a task for something like home-manager.
