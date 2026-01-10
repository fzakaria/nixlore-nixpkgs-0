From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: windows 10/11 compatibility
Date: Sat, 10 Jan 2026 01:54:08 +0000
Message-ID: <476695.c3731451571@nixpkgs.nixlore.dev>
In-Reply-To: <476695@nixpkgs.nixlore.dev>
References: <476695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476695#issuecomment-3731451571
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Even if the BE230 advertises PMF as capable, unless it's set to “Required”, Windows won’t allow 802.11be under WPA2.
>
> Which seems to be what is happening here.

It's similar, but a little different, since you're using WPA3.

Further, the Microsoft post suggests the fallback is 802.11ax (WiFi 6), which isn't working for you: "If the AP only offers WPA2-CCMP and no PMF, Windows drops back to 802.11ax by design."

---

I went looking for the WPA3 spec, and surprisingly found it: https://www.wi-fi.org/system/files/WPA3%20Specification%20v3.4.pdf

It says:

* For WPA3: "The AP's BSS Configuration shall be PMF Required, i.e., AP sets MFPC to 1 and MFPR to 1 in beacons and
probe responses of the BSS"
   * i.e. when [services.hostapd.radios.<name>.networks.<name>.authentication.mode](https://search.nixos.org/options?channel=25.11&show=services.hostapd.radios.%3Cname%3E.networks.%3Cname%3E.authentication.mode&query=hostapd+authentication.mode) == "wpa3-sae" (the default), MFP should be required, i.e. settings.ieee80211w should be "2"
* For WPA3-Transition: "The AP's BSS Configuration shall be PMF Capable, i.e., AP sets MFPC to 1 and MFPR to 0 in beacons and probe responses of the BSS."
    * i.e. when authentication.mode == "wpa3-sae-transition", MFP should be capable, i.e. settings.ieee80211w should be "1"

I can see from your example that you use the default of "wpa3-sae", which makes sense that settings.ieee80211w should be 2.

So the tl;dr bug is that ~all compliant stations (?) will be unable to auth to the default NixOS hostapd config, since it uses "wpa3-sae" and **capable** MFP. Doh. My commit did break that: https://github.com/NixOS/nixpkgs/commit/9e7c877de75835018551bbd3029ac4d83f3e31cc . Doh.

My commit did manage to ensure that authentication.mode == "wpa2-sha256" works out-the-box.

The open Q is how to get that working, while also each authentication mode works out the box (while preserving configurability). I think I know how. I'll raise a PR for that.
