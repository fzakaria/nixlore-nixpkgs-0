From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor-utils: fix cross compilation
Date: Mon, 05 Jan 2026 12:13:09 +0000
Message-ID: <477031.r3626615369@nixpkgs.nixlore.dev>
In-Reply-To: <477031@nixpkgs.nixlore.dev>
References: <477031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477031#pullrequestreview-3626615369
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually hold on - there is still two different bashes going in there:
```
head -n 1 /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/*
==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-audit <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-autodep <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-cleanprof <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-complain <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-decode <==
#!/nix/store/hkbylipx1iiawqdcjv858p501wv81bpm-bash-interactive-5.3p3/bin/bash

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-disable <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-enforce <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-genprof <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-logprof <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-mergeprof <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-notify <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-remove-unknown <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-teardown <==
#!/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash

==> /nix/store/ghgmdpj65ijsl827yb90q20l4qgwymlx-apparmor-utils-4.1.2/bin/aa-unconfined <==
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e
```
Is this intended?
