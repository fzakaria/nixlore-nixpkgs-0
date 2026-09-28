From: "Plopmenz" <Plopmenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/tpm2/pcrextend: add pcrosseperator
Date: Mon, 28 Sep 2026 19:52:38 +0000
Message-ID: <542672.c5877340971@nixpkgs.nixlore.dev>
In-Reply-To: <542672@nixpkgs.nixlore.dev>
References: <542672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542672#issuecomment-5877340971
X-GitHub-Login: Plopmenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.initrd.systemd.tpm2.enable currently acts as top level switch that also controls enable of the initrd tpm2 sub-services (pcrphases & pcrosseparator). It also enables common modules that are desired by anyone using initrd tpm2.

As such I believe it makes sense to remove `boot.initrd.systemd.storePaths = [ "${cfg.package}/lib/systemd/systemd-pcrextend" ];` from both sub-services, as this is already part of the shared common module (and both have an mkIf condition that explicitly requires it to be enabled). Either way I believe systemd-pcrextend is dynamically linked against tpm2-tss, so the current fragment doesn't work without the common module in it's current state.

Let me know if there are any objections against this removal and if I can add it to this PR or if you'd like me to open a new PR for it (as the removal from pcrphases is unrelated to this PR scope, but a minor change).
