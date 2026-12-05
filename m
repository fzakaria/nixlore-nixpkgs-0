From: "TomJohnZ" <TomJohnZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add endpointCommand option
Date: Sat, 05 Dec 2026 15:33:10 +0000
Message-ID: <559383.rc4811713892@nixpkgs.nixlore.dev>
In-Reply-To: <559383.patch.b363c190bce8@nixpkgs.nixlore.dev>
References: <559383@nixpkgs.nixlore.dev> <559383.patch.b363c190bce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559383#discussion_r4811713892
X-GitHub-Login: TomJohnZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix

Currently, if there's a transient DNS failure, the tunnel gets torn down: `set -e` causes this peer script to exit with an error, the service restarts, and the ExecStopPost script tears down the tunnel.

Instead, if we ignore errors on the `$(wg_setup}` command, the while loop will continue in spite of transient DNS failures.
```suggestion
            while true; do
              # Ignore temporary DNS failures with `|| true`
              # to prevent script from failing and pulling down the
              # WG interface in the ExecStopPost script
              ${wg_setup} || true
```
