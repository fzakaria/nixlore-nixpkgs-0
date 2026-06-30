From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark: doesn't allow capturing enp3s0 packets
Date: Tue, 30 Jun 2026 21:48:35 +0000
Message-ID: <530923.c4848182974@nixpkgs.nixlore.dev>
In-Reply-To: <530923@nixpkgs.nixlore.dev>
References: <530923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530923#issuecomment-4848182974
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the `packgage = pkgs.wireshark;` part is not really optional. The modules default is `pkgs.wireshark-cli`, which "just" provides tshark, which should work when the user is in the respective group, tho the issue creator is looking for `wireshark-qt`

That is the reason why https://github.com/NixOS/nixpkgs/issues/530923#issuecomment-4689325631 is observed.

For me wireshark can successfully capture packages, when using the aboves snippet and if its made sure that the user is in the `wireshark` group. You might want to verify that with the `groups` command.
