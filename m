From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: use absolute path in thumbnailer files
Date: Fri, 17 Jul 2026 11:17:36 +0000
Message-ID: <480060.c5002663179@nixpkgs.nixlore.dev>
In-Reply-To: <480060@nixpkgs.nixlore.dev>
References: <480060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480060#issuecomment-5002663179
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall Sorry for causing problems. It seems `freecad` does not need patching anymore, so the relevant part should be removed (https://github.com/NixOS/nixpkgs/pull/542809).

I checked Hydra for the logs of all the packages changed by this PR and only these 3 are currently failing:
- `dia`
- `f3d`
- `freecad`

Checking the last successful builds for these confirmed that:
- `dia` (https://hydra.nixos.org/build/332938198)
- `f3d` (https://hydra.nixos.org/build/334275641)

still require patching. So `freecad` seems to be the only package broken by this PR.

I also found that `ffmpegthumbnailer` still requires patching (https://github.com/NixOS/nixpkgs/pull/542910).
