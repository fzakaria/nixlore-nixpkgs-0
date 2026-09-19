From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Sat, 19 Sep 2026 20:58:20 +0000
Message-ID: <528908.c5745255579@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-5745255579
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj i don't think per-card country code is a thing?

this is the code for hostapd/wpa_supplicant:

https://git.w1.fi/cgit/hostap/tree/src/drivers/driver_nl80211.c#n2112

here is iw:

https://git.kernel.org/pub/scm/linux/kernel/git/jberg/iw.git/tree/reg.c#n72

so basically reg setting is done through the `NL80211_CMD_REQ_SET_REG` command and the `NL80211_ATTR_REG_ALPHA2` attr. The interface is not a part of this request.
