From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: wait for control server before autoconnect exits
Date: Thu, 19 Nov 2026 12:03:08 +0000
Message-ID: <589795.rc4628411826@nixpkgs.nixlore.dev>
In-Reply-To: <589795.rc4624328562@nixpkgs.nixlore.dev>
References: <589795@nixpkgs.nixlore.dev> <589795.rc4624328562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589795#discussion_r4628411826
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -241,6 +248,12 @@ in
>                    systemd-notify --ready
>                    exit 0
>                    ;;
> +                RunningFromCache)

Good points, thanks!

What changed:

- a failed `tailscale status` becomes state `Unavailable` and the loop keeps polling;
- `partOf = [ "tailscaled.service" ]`.

---

How it was tested:

- `systemctl restart tailscaled`: autoconnect restarted with it;
- `systemctl kill -s KILL tailscaled`: the automatic restart restarted autoconnect too;
- `systemctl stop` / `start tailscaled`: autoconnect stopped and started with it;
- socket moved away for 2 s: `State = Unavailable`, then polling went on in the same process;
- network back: autoconnect finished on `Running`.
