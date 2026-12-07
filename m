From: "ColaHikari" <ColaHikari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_35: 1.35.10+k3s1 -> 1.35.11+k3s1
Date: Mon, 07 Dec 2026 11:35:08 +0000
Message-ID: <597470.c7480748455@nixpkgs.nixlore.dev>
In-Reply-To: <597470@nixpkgs.nixlore.dev>
References: <597470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597470#issuecomment-7480748455
X-GitHub-Login: ColaHikari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks — closing this is fine, I checked #598663 and it already has `1.35.11+k3s1` with the same vendorHash I ended up with, so nothing is lost here.

For context on why I was pushing: 1.35.11 is the first release containing k3s-io/k3s#14836, which fixes k3s-io/k3s#14556. The deploy controller only treated mtime == 0 as immutable, but Nix pins store mtimes to `mtimeStore = 1`, so on NixOS any change to `services.k3s.manifests` (symlinked into /nix/store) was silently ignored on rebuild. k3s 1.35.10 and older are effectively broken for declarative manifest management on NixOS — not urgent for everyone, just worth knowing when timing #598663.

Point taken on the PR template and on pinging @NixOS/k3s instead of individual people. Will do both next time.
