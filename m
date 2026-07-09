From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 15:01:50 +0000
Message-ID: <539853.c4926490254@nixpkgs.nixlore.dev>
In-Reply-To: <539853@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#issuecomment-4926490254
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is ready. I won't build up to `pgmpy` again, that is quite expensive going through torch, but i did that before the suggested rename to `checkPhaseThreadLimitHook` and that worked (`pgmpy` itself was still broken, but i confirmed all the variables are present and set to 1 in the check processes).

I also added an escape hatch, logs about the hook being in use and the values it sets the variables to, as well as a global overwrite-able default, and adjusted the documentation accordingly. I added myself as maintainer to the hook, because this now gained a bit more complexity than my initial (naive) attempt in  #535725.

I expect as we optimize occupancy on hydra we'll find more of these magic variables to limit threads. The hook should be in a decent spot to accommodate additional thread limiting variables without the current API needing to be broken i believe.
