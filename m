From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/incus: rebuild stops all instances despite softDaemonRestart (stop propagation via Requires=incus.socket)
Date: Thu, 20 Aug 2026 16:35:53 +0000
Message-ID: <554662.c5358850539@nixpkgs.nixlore.dev>
In-Reply-To: <554662@nixpkgs.nixlore.dev>
References: <554662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554662#issuecomment-5358850539
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this assessment is correct, but I'd need to do some testing myself. The `incus.socket` doesn't look like it should change on switch, as it's quite simple and doesn't reference the incus package. https://github.com/NixOS/nixpkgs/blob/ffb3c9b700e759be2ef13237c9d8f953b32a1e46/nixos/modules/virtualisation/incus.nix#L521-L530

A snapshot from May is before https://github.com/NixOS/nixpkgs/pull/539440 which is related, and was also backported. Can you update to a more recent 26.05 or unstable and re-test? 

As an aside, I wouldn't recommend pinning to such an old nixpkgs commit. There have been multiple security patch rounds for Incus alone since May, and many more across the entire OS stack.
