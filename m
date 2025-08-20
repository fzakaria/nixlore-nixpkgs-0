From: "aporro1" <aporro1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: doesn't replace the docker socket with a symlink to its own
Date: Wed, 20 Aug 2025 08:40:37 +0000
Message-ID: <433630.c3204856340@nixpkgs.nixlore.dev>
In-Reply-To: <433630@nixpkgs.nixlore.dev>
References: <433630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433630#issuecomment-3204856340
X-GitHub-Login: aporro1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's sounds like a likely problem, but I think the bigger issue is builds being dependent on previous system state. Making modules account for undeclared state seems problematic.
maybe a middle ground might be to fail the build altogether instead of just logging a systemd warning? If the system can't achieve the declared configuration then to my understanding that is a build failure.
