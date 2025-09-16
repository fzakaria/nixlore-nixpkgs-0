From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 7.2.3 -> 7.3.0
Date: Tue, 16 Sep 2025 06:12:28 +0000
Message-ID: <443185.c3295721705@nixpkgs.nixlore.dev>
In-Reply-To: <443185@nixpkgs.nixlore.dev>
References: <443185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443185#issuecomment-3295721705
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some investigation:

The documentation recommends creating 3 directories:
https://docs.joinpeertube.org/install/any-os#prepare-peertube-directory
```sh
cd /var/www/peertube
sudo -u peertube mkdir config storage versions
sudo -u peertube chmod 750 config/
```
The settings may be inherited from `config/default.yaml`, which [has not changed in a while according to a git blame](https://github.com/Chocobozzz/PeerTube/blame/c922886f8a5dcfbc42e74352ce876b4d44c1a77c/config/default.yaml#L121).

I see that this commit added an extra setting, which may not be overriden by the Nix package: https://github.com/Chocobozzz/PeerTube/commit/c0f4de60770f3ff94fd3708c42dc09cf6eb69b3f

https://github.com/user-attachments/assets/aca43409-0387-41c1-80e2-33aedb354bb5

---

It looks like this setting is not defined in `nixos/modules/services/web-apps/peertube.nix`:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/peertube.nix#L427
