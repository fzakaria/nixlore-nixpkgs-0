From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to disable STEP compression.
Date: Sat, 27 Dec 2025 13:10:19 +0000
Message-ID: <460055.c3693968159@nixpkgs.nixlore.dev>
In-Reply-To: <460055@nixpkgs.nixlore.dev>
References: <460055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460055#issuecomment-3693968159
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@korken89 The one downside of this is that enabling this option causes kicad proper to not be pulled from cache, as its inputs are not the same as what hydra builds from, causing kicad to be rebuilt anytime one of its dependencies gets rebuilt, which is almost everytime I update from unstable.

Would it be possible to invert the dependency somehow, break out the 3d models into a package that depends on kicad? This way we could even exclude the 3d models from hydra alltogether, as 'building' the library from source on-device is trivial, unlike building kicad itself. Im not experienced enough with nix packaging to know if this is advisable or even possible.
