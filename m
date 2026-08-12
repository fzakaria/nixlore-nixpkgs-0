From: "davidedellagiustina" <davidedellagiustina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-keyring: keyring sometimes fails to unlock after login
Date: Wed, 12 Aug 2026 15:32:46 +0000
Message-ID: <504370.c5268939458@nixpkgs.nixlore.dev>
In-Reply-To: <504370@nixpkgs.nixlore.dev>
References: <504370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504370#issuecomment-5268939458
X-GitHub-Login: davidedellagiustina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after writing my original comment I dug out and found the same as @1000101: reboot did not solve the issue, the failure was consistent, and reverting to a 2-days-old NixOS config made the keyring work again.

What I found out is that if you create a new keyring `xxx` with an empty password, the credentials are stored in a **plaintext** file at `~/.local/share/keyrings/xxx.keyring`, whereas before the file was in some kind of **binary format**. I wasn't able to decode the binary format, but I recovered my credentials by reverting to an older NixOS configuration where the old keyring file was working. I think this is probably caused by a change in how `gnome-keyring` handles keyrings with an empty password -- not sure if it's intentional, since it possibly breaks all existing passwordless keyrings 🤔 

Moreover, this is probably unrelated to issue #504370, and I'd be inclined to say it's not NixOS-specific. Does anybody know a more suitable place to report this?

CC @1000101 @fxzzi for visibility
