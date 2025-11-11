From: "a-gavin" <a-gavin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: enable cli line editing and history
Date: Tue, 11 Nov 2025 20:40:55 +0000
Message-ID: <460584.c3518661226@nixpkgs.nixlore.dev>
In-Reply-To: <460584@nixpkgs.nixlore.dev>
References: <460584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460584#issuecomment-3518661226
X-GitHub-Login: a-gavin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I ran the following nixpkgs-review command and have successfully used the resulting hostapd binary with a handful of basic open, WPA2, WPA3 configs.
> 
> Sounds great! While reviewing this I found the following comment in the upstream config file in hostapd:
> 
> > ```
> > # Include internal line edit mode in wpa_cli. This can be used as a replacement
> > # for GNU Readline to provide limited command line editing and history support.
> > ```
> >   
> > #CONFIG_WPA_CLI_EDIT=y
> 
> It also enables this option by default only on android platforms, which tleads me to believe that there should be a way to get the same behavior by using readline

Hey, thanks for the quick review!

Just so I understand correctly, is your ask for this PR to adjust the default behavior with this option, or to investigate GNU readline support in `hostapd`? I'd be happy to resubmit with an 'opt-in' for this option, rather than enabling by default. That would match upstream (non-Android) more closely. That I understand, upstream `hostapd` doesn't presently support GNU readline.

Regarding GNU readline support versus WPA CLI support, as you mention upstream `wpa_supplicant` supports both (see [here](https://git.w1.fi/cgit/hostap/tree/wpa_supplicant/Makefile#n1756) in upstream Makefile). However, my understanding is that upstream `hostapd` only supports the internal CLI library (see [here](https://git.w1.fi/cgit/hostap/tree/hostapd/Makefile#n1257) in the upstream Makefile). It would be possible to add support for GNU readline in `hostapd`, but it's GPL licensed, and I don't really feel like poking the bees nest given how many vendors use it :smile:
