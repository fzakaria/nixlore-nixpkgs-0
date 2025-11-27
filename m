From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teleport: tsh hardcodes nix store path in kube config
Date: Thu, 27 Nov 2025 13:41:27 +0000
Message-ID: <465569.c3585932211@nixpkgs.nixlore.dev>
In-Reply-To: <465569@nixpkgs.nixlore.dev>
References: <465569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465569#issuecomment-3585932211
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think this has always been an issue, at least on darwin. I think #120740 only fixed the wrapper (pointing to `tsh` instead of `.tsh-wrapped`).

I'm happy to test or even provide a patch for this. I'm just unsure about how we should fix this. I've been patching the code to pick up `tsh` from `PATH` instead of relying on `os.Executable()`. This works for me, but I'm not sure why upstream is using absolute paths in the first place. There's probably a good reason for it.
