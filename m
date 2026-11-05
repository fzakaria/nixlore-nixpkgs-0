From: "mansaliacom" <mansaliacom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Thu, 05 Nov 2026 18:47:42 +0000
Message-ID: <576986.c6666343418@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6666343418
X-GitHub-Login: mansaliacom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR inadvertently broke usage of v2ray-rules-dat in assets inputs of xray. Xray is told to search in $out/share/xray, while v2ray-rules-dat only exposes $out/share/v2ray. I fixed it on my end by appending `ln -s $out/share/{v2ray,xray}` to postInstall, but is that really how we want to leave things?

Do also note that the switch to xray-rules-dat also broke my config, which expected a number of geoip entries to be present, which are not in the basic distribution of xray-rules-dat. IIRC there's only RU, CN, and IR zones defined in lite version of geoip (which is what gets provided by xray-rules-dat package right now).
