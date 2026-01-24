From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sat, 24 Jan 2026 23:41:18 +0000
Message-ID: <480355.c3795703521@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3795703521
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue is probably related to https://github.com/NixOS/nixpkgs/pull/427528, as [the corresponding comment in the breaking changes thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/116) notes that certificates should be made accessible to the wpa_supplicant user.

> Failed load CA in DER format error:80000002:system library::No such file or directory

Yes, it could be due to the hardening. If the certificate is your home directory, this will not be bind-mounted into the namespace of wpa_supplicant, so the path will appear to not exist.

> we should modify the wpa_supplicant service to allow certs to be read everywhere, 

We can surely document this better, but allowing full filesystem access just to read a certificate completely defeats the hardening.

Also, I suspect that most (if not all) certificates used by universities for eduroam are in fact signed by a trusted CA, so it would be enough to configure wpa_supplicant to use the sytem trust store and you wouldn't even need to add the certificate manually.
