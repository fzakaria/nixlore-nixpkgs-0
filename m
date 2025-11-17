From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wireguard-networkd: `privateKeyFile` changes to secret file not reflected on update
Date: Mon, 17 Nov 2025 22:45:04 +0000
Message-ID: <462637.c3544169711@nixpkgs.nixlore.dev>
In-Reply-To: <462637@nixpkgs.nixlore.dev>
References: <462637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462637#issuecomment-3544169711
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a bug per se, but it's an interesting situation.

Let's first consider what happens when you just execute the first five steps:

> 1. use `networking.wireguard` with `useNetworkd` enabled
> 2. use a secret file (i.e. non-nixy file path) for `networking.wireguard.interfaces.<name>.privateKeyFile`
> 3. rebuild nixos config
> 4. verify value by `doas wg show all private-key`
> 5. change content of the aforementioned secret file

At this point, if you check the private key used by Wireguard, you will see that it hasn't been updated. But isn't _that_ strange, too? The system has been declaratively configured to use this private key file, and yet the system state is out of sync with the configuration.

I haven't tested this, but I think the solution here is to `networkctl reload` after you update the key. If that doesn't work, maybe systemd credentials are getting in the way.

The purpose of `nixos-rebuild` is to apply _configuration changes_ to the system. The private key file is not configuration in this sense - it's system state. Since the configuration hasn't changed, it's correct that `nixos-rebuild` does nothing.

In any case, I don't think the desired behavior ought to be that `nixos-rebuild` does anything here, but rather that changes to the private key file are automatically reflected. And honestly, I'm not convinced that that would be desirable behavior either; it makes sense to me that an admin would want to be able to shuffle files around without taking down their Wireguard tunnels.

I would suggest to look into whether `networkctl reload` or restarting/reloading `systemd-networkd.service` picks up the new private key. If one of those works, you can bake that into your key rotation script. If nothing works, maybe we ask how systemd intends for this to be done.
