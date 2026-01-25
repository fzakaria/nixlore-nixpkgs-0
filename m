From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sun, 25 Jan 2026 02:27:11 +0000
Message-ID: <480355.c3795848702@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3795848702
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Its fine and all to document this, but I really think this NEEDS TO BE opt-in. It is breaking peoples system. This is not okay. It may be fine to tell a developer how to fix this, but this will NOT work for normal users.

Well, breaking changes sometimes happen: this is expected in the unstable channel and was communicated properly, I think. I also just opened https://github.com/NixOS/nixpkgs/pull/483534 to make this even clearer.

I'm sorry, but I will not easily change my mind on this point: the hardening needs to be done by default, precisely to protect the normal users, otherwise it's as good as nothing.

I guess it would be possible to add a toggle for the hardening (it is complicated and need to build two wpa_supplicant packages, though) or adding exceptions using
```
services.systemd.wpa_supplicant.serviceConfig = {
  ProtectHome = lib.mkForce false;
  BindReadOnlyPaths = [ "/path/to/cert" ];
};
```
but it seems a lot more complicated than just moving the certificate to `/etc/wpa_supplicant`.
