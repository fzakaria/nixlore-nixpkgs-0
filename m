From: "ndossche" <ndossche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php84: enable reproducible phars
Date: Sun, 23 Nov 2025 10:18:59 +0000
Message-ID: <463814.c3567793955@nixpkgs.nixlore.dev>
In-Reply-To: <463814@nixpkgs.nixlore.dev>
References: <463814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463814#issuecomment-3567793955
X-GitHub-Login: ndossche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ndossche could you explain why this can't be patched upstream? I didn't get it.

I took a look again and misread the `ts = (sde) ? strtoul(sde, NULL, 10) : time(0);` line where I thought it defaulted to timestamp 0 if SDE was not set.
Defaulting to 0 is what Ubuntu/Debian does and then it causes issues like this: https://github.com/php/php-src/issues/18937
Now I see that's not the case, my apologies.
I think the time patch is something that could be upstreamed.
Regarding the file ordering patch I think that it can also be upstreamed, if the command stays portable across different operating systems, I didn't check if that's the case.
