From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Thu, 20 Nov 2025 11:36:01 +0000
Message-ID: <460445.c3557523108@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3557523108
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. (Didn't test -- but 'nutmon' is the name used by the NixOS module too.)

Thanks @bjornfor, the only possible issue is when the user provides another user for the service to run as (using `power.ups.upsmon.user`) rather than the default, which I realized in a previous comment https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3513780028:

> This does however raise another question; Since the package is built by Hydra, and the pre-built package is then presented to the user it will be built using the nutmon user and cannot be changed unless the user builds it themselves. This could cause an issue if the user sets power.ups.upsmon.user to something other than nutmon. 🤔

When the user sets `power.ups.upsmon.user` to something other than `nutmon`, the udev file will still reference `nutmon`.
I don't think the majority of users would change it but I would still assume some would. :)

How do you think we should handle that if at all?
