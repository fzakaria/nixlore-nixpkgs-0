From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: systemdUkify
Date: Sat, 25 Apr 2026 19:20:18 +0000
Message-ID: <513346.c4320373020@nixpkgs.nixlore.dev>
In-Reply-To: <513346@nixpkgs.nixlore.dev>
References: <513346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513346#issuecomment-4320373020
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the meson file in the systemd source you are not building `systemd`, but 
`systemdUkify`, which has the additional `want_ukify` flag enabled and requires the `pefile` dependency.

This breakage was apparently introduced with the update from 259 to 260. See https://hydra.nixos.org/build/326908452
