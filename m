From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Thu, 05 Nov 2026 15:07:44 +0000
Message-ID: <583203.c6661437990@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6661437990
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a example of my temporary fix until perhaps the restriction allow-list is expanded to cover
```nix
boot = {
    kernelModules = [ "af_alg" ];                # AF_ALG needs to be loaded before systemd-sysctl.service
    kernel.sysctl."crypto.af_alg_restrict" = 0;  # AF_ALG deprecation causes some EAP-TLS handshakes to fail with iwd
};
```
