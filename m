From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.138.0 -> 1.122.17
Date: Thu, 02 Apr 2026 20:34:28 +0000
Message-ID: <505525.c4180336827@nixpkgs.nixlore.dev>
In-Reply-To: <505525@nixpkgs.nixlore.dev>
References: <505525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505525#issuecomment-4180336827
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> passthru.updateScript = nix-update-script { };

Are there some extra arguments that needed to be passed? 

When just changing it like requested, it does downgrade aswell in case that an LTS is linked as "latest" release (which is the issue with the custom script aswell)

```
nix-shell maintainers/scripts/update.nix --argstr commit true --argstr package victoriametrics
this derivation will be built:
  /nix/store/34j1a4kc2c5lvcwhyr9akmwsr75qn3js-packages.json.drv
these 3 paths will be fetched (3.95 MiB download, 13.24 MiB unpacked):
  /nix/store/qyv53700yp88g7wr0wamdab5v6cv6hq1-git-lfs-3.7.1
  /nix/store/0a7326j0l4lhqkdwgwv9hx37jfz9i4fr-nix-prefetch-git-26.05
  /nix/store/891agg3561hn86sfyym932jq56ii2fra-nix-update-1.14.0
copying path '/nix/store/qyv53700yp88g7wr0wamdab5v6cv6hq1-git-lfs-3.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/0a7326j0l4lhqkdwgwv9hx37jfz9i4fr-nix-prefetch-git-26.05' from 'https://cache.nixos.org'...
copying path '/nix/store/891agg3561hn86sfyym932jq56ii2fra-nix-update-1.14.0' from 'https://cache.nixos.org'...
building '/nix/store/34j1a4kc2c5lvcwhyr9akmwsr75qn3js-packages.json.drv'...

Going to be running update for following packages:
 - VictoriaMetrics-1.138.0

Press Enter key to continue...

Running update for:
Bereite Arbeitsverzeichnis vor (neuer Branch 'update-tmpf5m05iee')
Aktualisiere Dateien: 100% (51881/51881), fertig.
HEAD ist jetzt bei 77a8f1825949 victoriametrics: replace custom upadateScript with nix-update-script
Enqueuing group of 1 packages
 - VictoriaMetrics-1.138.0: UPDATING ...
[nixos-unstable-custom 84b9bbf03215] victoriametrics: 1.138.0 -> 1.136.3
 Date: Thu Apr 2 20:32:38 2026 +0000
 1 file changed, 2 insertions(+), 2 deletions(-)
Branch update-tmpf5m05iee entfernt (war 93c2b47a0e88).

Packages updated!
```
