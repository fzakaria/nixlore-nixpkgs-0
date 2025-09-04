From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uv: uv sync fails in docker when build backend is uv_build with a higher version
Date: Thu, 04 Sep 2025 09:44:34 +0000
Message-ID: <440101.c3252847888@nixpkgs.nixlore.dev>
In-Reply-To: <440101@nixpkgs.nixlore.dev>
References: <440101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440101#issuecomment-3252847888
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What an interesting case; I suspect this is actually an upstream bug, and has little to do with Nix(OS).
What happens when you rerun the script using `uv init --build-backend=uv` instead?

EDIT: I see you noticed this does not fail with `uv with a different build backend works fine`, so I suppose there is different I/O happening from `uv init`'s dep fetch behaviour and that of `uv sync`. This makes it more likely that this is indeed an upstream bug. 

Can you open an issue in their issue tracker, and make sure to reference the fact that you had to patchelf?
Response time is usually very positive, and they'd be glad to have such a thoroughly investigated bug submitted.
