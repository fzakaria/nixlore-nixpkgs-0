From: "peterc-s" <peterc-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Fri, 10 Apr 2026 08:41:56 +0000
Message-ID: <480355.c4222293824@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-4222293824
X-GitHub-Login: peterc-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This issue is probably related to [#427528](https://github.com/NixOS/nixpkgs/pull/427528), as [the corresponding comment in the breaking changes thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/116) notes that certificates should be made accessible to the `wpa_supplicant` user. The setup script given by my university (probably like most others) puts the CA certificate somewhere under my home directory, which `wpa_supplicant` can't access.
> > 
> > Solving this would involve manually copying the certificate file over to `/etc/wpa_supplicant/` and running `chown wpa_supplicant` on it as advised. That said I haven't tried this myself (and won't be able to for a while), so if someone can say if it helped that would be nice!
> 
> So I tried the fix this morning and it works perfectly, I am now able to connect to `eduroam` without issues. I will now close this issue, thanks everyone for the help.
> 
> For those who come after, the comment mentioned above is the answer. In summary, put your cert file in `/etc/wpa_supplicant` and give ownership to `wpa_supplicant` (both group and user), that should do the trick.

Unfortunately didn't seem to work in my case. My university provides a .pem, .crt, and .p12. I moved them and `chown wpa_supplicant:wpa_supplicant`ed them. Also tried `/etc/ssl/certs`.

EDIT: it turns out, the `.nmconnection` that it installs adds paths for the certificates, edited them and it worked. Might update the Wiki with a tip.
