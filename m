From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-volume: 3.9.0 -> 4.0.0
Date: Fri, 20 Feb 2026 07:47:25 +0000
Message-ID: <492270.c3932222145@nixpkgs.nixlore.dev>
In-Reply-To: <492270@nixpkgs.nixlore.dev>
References: <492270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492270#issuecomment-3932222145
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapProgram "$out/bin/i3-volume" \
            --prefix PATH : "${
              prev.lib.makeBinPath [
                prev.bc
                prev.coreutils
                prev.gawk
                prev.gnugrep
                prev.jq
                prev.pipewire
                prev.wireplumber
              ]
            }"

Maybe worth wrapping with PATH? The script has many dependencies that were not accounted for in the original packaging. This is the list for v4.0.0 that I already tested.
