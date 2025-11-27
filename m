From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teleport: tsh hardcodes nix store path in kube config
Date: Thu, 27 Nov 2025 14:26:55 +0000
Message-ID: <465569.c3586153281@nixpkgs.nixlore.dev>
In-Reply-To: <465569@nixpkgs.nixlore.dev>
References: <465569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465569#issuecomment-3586153281
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I had to guess, it's probably using absolute paths so you can have multiple versions of teleport configured in kube config? In which case we could have each version of teleport install a versioned symlink (e.g. `tsh-16`, `tsh-17`) and they can all co-exist in `PATH`. Though that feels like a pretty big change from upstream. And the kube config would need to be re-generated on each major `tsh` upgrade.
