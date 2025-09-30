From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: apply `openDefaultPorts` even if `enable` is `false`
Date: Tue, 30 Sep 2025 18:49:36 +0000
Message-ID: <444738.c3353397472@nixpkgs.nixlore.dev>
In-Reply-To: <444738@nixpkgs.nixlore.dev>
References: <444738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444738#issuecomment-3353397472
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's a good point @LunNova.

Do you think renaming the option to clarify would solve this, or do you see this use-case ("open ports but don't enable service") as out of scope for the module?

Looking through the docs, the only related guidance I found is [here](https://github.com/NixOS/nixpkgs/blob/82a2c5e841ea12fa418b3a3e7a9391e8ba161b05/nixos/README.md#new-modules):

> * Ensure that the module respect other modules functionality.
>     * For example, enabling a module should not open firewall ports by default.

But IMO this refers to the opposite behavior (i.e. "`enable = true` should not imply open ports").
