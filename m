From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Fri, 08 May 2026 15:43:53 +0000
Message-ID: <517991.r4253214478@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#pullrequestreview-4253214478
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To be quite honest, I've always found it unfortunate that the clevis code infects the ZFS module in this way, and I'm extremely hesitant to do it again for tzpfms. I think the right way to do this would be a systemd credential per-dataset that `zfs-import-${pool}.service` loads with `ImportCredential`. If such a credential is provided, it is used for the dataset's key, or else it falls back to the standard `keyLocation`-based loading. This way clevis and tzpfms could simply be credential providers instead. Either by way of oneshot services that load the keys into files in `/run/credstore/` or socket-activated services with sockets in `/run/credstore/` that systemd will send credential requests to.

IMO it's worth blocking on this, though obviously @adamcstephens and @amarshall are free to decide that it's not. The increased coupling of ZFS and other modules is something we should stop here rather than letting it get worse.
