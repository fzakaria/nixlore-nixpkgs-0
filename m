From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: fix restoring system clock from RTC
Date: Wed, 02 Dec 2026 08:39:35 +0000
Message-ID: <586701.c7339749490@nixpkgs.nixlore.dev>
In-Reply-To: <586701@nixpkgs.nixlore.dev>
References: <586701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586701#issuecomment-7339749490
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vifino The example in `man 5 chrony.conf` gives the example of `dumpdir` as `/run/chrony`. The example for RTC tracking is the only one which gives `/var/lib/chrony` for `dumpdir`. The introduction to that section reads

> This section considers a computer that has occasional connections to the Internet and is turned off between ‘sessions’. In this case, chronyd relies on the  computer’s  RTC  to  maintain  the time between the periods when it is powered up.

For a public NTP server, the example specifically mentions `/run/chrony` as a `dumpdir` value. From the text of that example:

> The -r option with the dumpdir directive shortens the time in which chronyd will not be able to serve time to its clients when it needs to be restarted (e.g. after upgrading to a newer version, or a change in the configuration).

Hence my question.
