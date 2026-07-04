From: "kevinholtkamp" <kevinholtkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/authelia: All secrets are globally readable in nix store
Date: Sat, 04 Jul 2026 17:08:36 +0000
Message-ID: <538350.c4883171792@nixpkgs.nixlore.dev>
In-Reply-To: <538350@nixpkgs.nixlore.dev>
References: <538350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538350#issuecomment-4883171792
X-GitHub-Login: kevinholtkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it does, sorry if I was not specific enough.

The other services take strings which then get used by the application during runtime. Immich for example:

https://github.com/user-attachments/assets/66beeaba-6b63-4f04-bae0-842e6d6d3ebf

Which then gets used as an EnvironmentFile for the underlying systemd-service.

To maybe clarify my question:
Is there a reason why the authelia module takes path literals, copies them to the nix store, and sets the environment variable of the underlying systemd-service (`AUTHELIA_STORAGE_ENCRYPTION_KEY_FILE` for example) to the nix store path, instead of just taking strings and mapping them to the respective environment variables

I was confused why the authelia module wants paths instead of strings, but didn't think much of it until I realized that it copies them to the store.
I would assume that many other less experienced people are unknowingly doing the same and thus storing secrets in their nix store
