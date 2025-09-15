From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: add option to pass additional configuration files
Date: Mon, 15 Sep 2025 11:39:00 +0000
Message-ID: <437247.c3291728527@nixpkgs.nixlore.dev>
In-Reply-To: <437247@nixpkgs.nixlore.dev>
References: <437247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437247#issuecomment-3291728527
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the patch doesn't look too complex, so maybe that would actually be the better option. the current implementation limits this to 15 additional config files though, as soon as a 16th file is passed, the statically sized array would not have a `null` at the end anymore, making all the loops read out of bounds. 17 and more files would also make the argument parser write beyond the end of the array. probably should limit the config parser to `array size - 1` additional config files to prevent that from happening
