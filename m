From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider-with-plugins: fix plugin discovery
Date: Thu, 24 Sep 2026 03:05:28 +0000
Message-ID: <566382.c5806721870@nixpkgs.nixlore.dev>
In-Reply-To: <566382@nixpkgs.nixlore.dev>
References: <566382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566382#issuecomment-5806721870
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to play with this:

1. Build the package with `nix-build -A tidal-cycles-full -o result-tidal`
2. Open a terminal and run ` ./result-tidal/bin/superdirt-start 2>&1 | tee /tmp/superdirt-manual.log`
3. Wait for SuperDirt to print that it's listening.
4. Open a second terminal and run `./result-tidal/bin/tidal-cycles`
5. In the terminal from (4), run:
    - `d1 $ sound "crow"`
    - `d1 $ sound "supersquare supersaw superpwm supernoise" # note "0"`
    - `d1 $ sound "superhex" # note "0"`
    - `d1 $ sound "superpiano" # note "0"`
    - `hush`
