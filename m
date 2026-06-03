From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/boot: system no longer boots with systemd stage 1
Date: Wed, 03 Jun 2026 15:30:17 +0000
Message-ID: <527478.c4614051543@nixpkgs.nixlore.dev>
In-Reply-To: <527478@nixpkgs.nixlore.dev>
References: <527478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527478#issuecomment-4614051543
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any other good solutions for this setup with systemd stage 1, that would maybe avoid the cryptkey partition altogether?

You could invert the whole logic. Right now you're unlocking a LUKS2 volume for a key that you then use of your ZFS and your swap.

Instead, you could store the keyfile for your swap on your root ZFS volume, e.g. at `/.swap.key` and then use this key from the ZFS volume for your swap. This is also what I suggested in the comment I linked above. As also described in the comment, you could also put an fs on /dev/mapper/cryptkey, mount this to something like `/keys` store the key there (.e.g `/key/.root.key`) and use that to unlock both your swap and your ZFS.
