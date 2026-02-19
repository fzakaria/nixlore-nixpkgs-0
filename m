From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Thu, 19 Feb 2026 09:23:59 +0000
Message-ID: <476425.c3925849160@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3925849160
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sharing what you all tried.

> LATER: seems to be working fine now...

I assume it still works fine for now. Great. Would you mind giving us another update on 4th workaround in a couple days again, just to ensure it really works reliably? :)

Why is IPv6 so important for you? IPv4 works flawlessly for me. All websites and services still support it, and it will probably stay like this for many years to come. If you need IPv6, maybe look into https://developers.google.com/speed/public-dns/docs/dns64 as a workaround with this modem.

For reference, below is how I had set up DNS over TLS with Quad9. You would have to change the nameservers with the ones in Google's website.

```
# Quad9 - DNS over TLS
networking.nameservers = [ "2620:fe::fe" "2620:fe::9" "9.9.9.9" "149.112.112.112"];
# Let's configure systemd-resolved to use DNS over TLS, DNSSEC.
services.resolved.enable = true;
services.resolved.dnssec = "true";
services.resolved.extraConfig = ''
  DNSOverTLS=yes
'';
```
