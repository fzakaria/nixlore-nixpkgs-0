From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Fri, 06 Nov 2026 11:24:44 +0000
Message-ID: <583203.c6683706758@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6683706758
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a example of my temporary fix until perhaps the restriction allow-list is expanded to cover
> 
> boot = {
>     kernelModules = [ "af_alg" ];                # AF_ALG needs to be loaded before systemd-sysctl.service
>     kernel.sysctl."crypto.af_alg_restrict" = 0;  # AF_ALG deprecation causes some EAP-TLS handshakes to fail with iwd
> };

@nacno-toporiame does this diff(-ish) work for you? I still get bad cert'd with this patch and using systctl disable workaround - but the cert is definitely fine as i can authenticate when using wpa_supplicant
https://github.com/jadewilk/nixos/pull/2/changes

will trace iwd later to get some better logs - there has got to be some other scheme missing for me :|
