From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: windows 10/11 compatibility
Date: Sun, 04 Jan 2026 19:06:25 +0000
Message-ID: <476695.c3708342201@nixpkgs.nixlore.dev>
In-Reply-To: <476695@nixpkgs.nixlore.dev>
References: <476695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476695#issuecomment-3708342201
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It took me a few hours to figure out why.

> Debugging wifi issues is no fun!

Heh. I *almost* had an excuse to buy some pretty fancy SDR hardware to figure this out. :)

> That was 2y ago. Are you upgrading from an older NixOS?

No, I just had quarantined all of the win10/11 clients to the wifi4 BRCM4366 APs, which don't have this problem.  
 
> Do we know if this is all Windows 10/11 clients, or just some? It would be surprising if Windows 10/11 support hadn't worked for 2 years.

It could just be enterprise MDM win11 boxes with some proactive anti-KRACK IT policy. Now I know what is causing the problem I can ask. 

> > Windows gives the helpful error message "Can't connect to network"
> > unless MFP-required is set in the AP beacons.

> In NixOS's default hostapd, hostapd will force MFP for SAE (i.e. for WPA3 clients). This is what sae_require_mfp=1 does.

Perhaps this is a hostapd bug, because a scan dump of the NixOS AP (which is how I figured this out) *with* `sae_require_mfp=1` in the generated `hostapd.conf`:

```
        RSN:     * Version: 1
                 * Group cipher: CCMP
                 * Pairwise ciphers: CCMP
                 * Authentication suites: SAE
                 * Capabilities: 16-PTKSA-RC 1-GTKSA-RC MFP-capable (0x008c)
```

whereas when I enable a wifi5 hotspot on my android phone, a scan dump has:

```
        RSN:     * Version: 1
                 * Group cipher: CCMP
                 * Pairwise ciphers: CCMP
                 * Authentication suites: SAE
                 * Capabilities: 16-PTKSA-RC 1-GTKSA-RC MFP-required MFP-capable (0x00cc)
```
 
Or it could be a windows bug or bad IT policy where if the AP doesn't return `MFP-required` in the probe response, it doesn't even try to associate. 
 
> Setting ieee80211w = 2 will break WPA2 devices that don't have MFP, e.g. ThinkPad x230. This is only device I know that would be impacted, but there are likely more.

Mmm. Especially embedded and fixed function systems that can't be upgraded. 

> It'd be great if we could prevent breaking clients. It's too easy in hostapd to make a change that fixes one thing, but breaks another, and often there's a setting allows the best of both worlds. Figuring that out requires knowing what clients actually need. Do we have any docs on what Windows 10/11 needs?

Maybe someone with better search skills than me can dig that out of Microsoft. I'll file a ticket with my enterprise IT and see if I can get some information there. 

It would be a fun project to deploy those requirements onto a hwsim based NixOS test environment...

> What does openwrt do here?

The [docs](https://openwrt.org/docs/guide-user/network/wifi/basic) seem to indicate that `ieee80211w` is disabled (0) by default. 

Looking through the remainder of the scan dump, it seems that of the 18 APs that my laptop could see, only my 3 NixOS ones had 802.11w enabled. 

Thinking a bit about this, maybe a good solution is to provide users with a few options:

 - a maximum compatibility wifi4/wifi5 config with a caveat about the security problems
 - a wifi6/wifi7 config with a caveat about the compatibility problems
