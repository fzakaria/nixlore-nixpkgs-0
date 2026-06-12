From: "ChemicalCarnivore" <ChemicalCarnivore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Fri, 12 Jun 2026 08:50:53 +0000
Message-ID: <461881.c4689283262@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4689283262
X-GitHub-Login: ChemicalCarnivore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Somehow you are missing the opengl driver libraries in the polymc environment. I don't use nix so I'm not sure how to fix it but this issue usually always happens when OpenGL isn't available... else if you are using wayland this does tend to happen randomly on newer lwjgl. You could also try the normal lwjgl 2 version of GTNH and see if that fixes the crash

ugh, you're right, it seems to be a quirk of my setup of niri (wayland) /nvidia: https://github.com/GTNewHorizons/lwjgl3ify/issues/317

discovered after going down a rabbit hole with __GL_THREADED_OPTIMIZATIONS=0 and trying to run in xwayland. but SDL_VIDEODRIVER=wayland did the job.
