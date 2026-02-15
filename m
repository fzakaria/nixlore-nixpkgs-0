From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: Periodic hangs due to cachefile write failures with read-only /etc
Date: Sun, 15 Feb 2026 23:37:55 +0000
Message-ID: <490829.c3905482131@nixpkgs.nixlore.dev>
In-Reply-To: <490829@nixpkgs.nixlore.dev>
References: <490829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490829#issuecomment-3905482131
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean to override `systemd.services.zfs-import-$POOL.script` entirely? If I understand correctly, this would require reproducing much of `zfs.nix` in my local configuration to generate a similar script.

I will send a PR. I didn't originally because I wasn't sure what the option should look like. Specifically, would it be acceptable to add something like `boot.zfs.importOptions` that applies to all pools, or would there need to be separate options like `forceImportRoot` and `forceImportAll`?
