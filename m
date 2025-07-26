From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Sat, 26 Jul 2025 22:28:53 +0000
Message-ID: <426765.c3123457078@nixpkgs.nixlore.dev>
In-Reply-To: <426765@nixpkgs.nixlore.dev>
References: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765#issuecomment-3123457078
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an alternative package?

It depends on the specific hardware, but sometimes no. The main alternative that I know of is B43 I believe, and you can find it's [list of supported devices here](https://wireless.docs.kernel.org/en/latest/en/users/drivers/b43.html#list-of-hardware), or the brcm80211 drivers which you can find their [supported devices list here](https://wireless.docs.kernel.org/en/latest/en/users/drivers/brcm80211.html).

For example, I have a 2015 Macbook Air which has the BCM4360 Rev 3 (14e4:43a0) which the list says is not supported by B43 and the only listed alternative is "wl" which is this insecure driver, broadcom-sta.

b43 also apparently doesn't support 5Ghz so that's a major downgrade over the wl driver.

> If not, is it wise to exclude this package from the Live CD?

This might be something to consider, but I don't think I'm qualified to make the decision to include an insecure package, but since the driver is [known](https://blog.quarkslab.com/reverse-engineering-broadcom-wireless-chipsets.html) [to be](https://www.cve.org/CVERecord?id=CVE-2019-9501) [insecure](https://www.cve.org/CVERecord?id=CVE-2019-9502), then I don't think it should be included by default and instead the user should decide if they want to accept the risk in order to use their WiFi hardware. 

It's just that the installer doesn't support that edge case, and until that is addressed it should be removed so that people can install NixOS *at all* (with the graphical installer) on their old laptops.

Something else that maybe should be done in the removal of broadcom-sta from the installer is to check what WiFi adapters *were* using broadcom-sta and if they support B43/brcm80211 then we should switch them to use that instead? The kernel should handle b43/brcm80211 supported adapters automatically but it also might require a firmware component? I'm not sure.
