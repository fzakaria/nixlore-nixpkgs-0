From: "Booster884" <Booster884@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sat, 24 Jan 2026 13:36:58 +0000
Message-ID: <480355.c3794640590@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3794640590
X-GitHub-Login: Booster884
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is probably related to #427528, as [the corresponding comment in the breaking changes thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/116) notes that certificates should be made accessible to the `wpa_supplicant` user. The setup script given by my university (probably like most others) puts the CA certificate somewhere under my home directory, which `wpa_supplicant` can't access.

Solving this would involve manually copying the certificate file over to `/etc/wpa_supplicant/` and running `chown wpa_supplicant` on it as advised. That said I haven't tried this myself (and won't be able to for a while), so if someone can say if it helped that would be nice!
