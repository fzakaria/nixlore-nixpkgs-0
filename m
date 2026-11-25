From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: 1.0.3 -> 1.0.4
Date: Wed, 25 Nov 2026 19:18:08 +0000
Message-ID: <593220.rc4699726759@nixpkgs.nixlore.dev>
In-Reply-To: <593220.patch.58474fa5b8f9@nixpkgs.nixlore.dev>
References: <593220@nixpkgs.nixlore.dev> <593220.patch.58474fa5b8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593220#discussion_r4699726759
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix

adding something like this here would install the units in a way that systemd.packages could use, i think

```bash
    install -Dm644 admin/systemd/upki.sysusers $out/lib/sysusers.d/upki.conf
    install -Dm644 -t $out/lib/systemd/system admin/systemd/upki-fetch.{service,timer}
    substituteInPlace $out/lib/systemd/system/upki-fetch.service \
      --replace-fail "/usr/bin/upki" "$out/bin/upki"
```
(feel free to write this however you want, i am *far* from a shell-knower, but rooooughly something of this shape)

(also feel free to punt this off to a later pr, or for someone else, or whatever. just wanted to leave it here while i was looking at it)
