From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 08 Nov 2025 23:51:24 +0000
Message-ID: <449939.c3507173437@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3507173437
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it is related to the slow boot behavior last reported, but I recently found my LUKS device had mount issues for the encrypted swap partition which also made fans spin without a whole lot of info for about 90 seconds.

Near as I can tell the install helper (Calamares?) doesn't assign `boot.initrd.luks.devices."luks-<UID>".device = "/dev/disk/by-uuid/<UID>";` in such cases, and it was [StackOverflow](https://unix.stackexchange.com/questions/529047/is-there-a-way-to-have-hibernate-and-encrypted-swap-on-nixos) that fixed me!...  err, well fixed the slow-boots that is
