From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd,wpa_supplicant: 2.11 -> 2.12
Date: Mon, 14 Sep 2026 15:38:04 +0000
Message-ID: <561106.c5666554296@nixpkgs.nixlore.dev>
In-Reply-To: <561106@nixpkgs.nixlore.dev>
References: <561106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561106#issuecomment-5666554296
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update looks good to me. Regarding hostapd, the defaults continue to work as far as i can see, but for anyone using `basic_rates`, `supported_rates` or `beacon_rate` will need to use per bss settings now otherwise they will only apply to the first BSS.

Since we don't have options declared for any of these this is up to the user i guess? Theoretically we can add warnings on those three global options to point to the bss specific `settings` segment.
