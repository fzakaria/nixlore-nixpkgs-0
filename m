From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Fri, 13 Mar 2026 16:22:36 +0000
Message-ID: <498801.c4056342638@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4056342638
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a non-zero timestamp and still ran into this.

Another alternative, is to run both commands from the same shell, something like this:
 ```python
   run_wrapper(
       [
           "sh", "-c",
           f'journalctl -f --unit="$1" --output=cat &'
           f' JPID=$!;'
           f' systemd-run {systemd_run_flags} -- "$2"/bin/switch-to-configuration "$3";'
           f' RC=$?; kill $JPID; wait $JPID 2>/dev/null; exit $RC',
           "sh",
           unique_unit_name,
           str(path_to_config),
           str(action),
       ],
       sudo=sudo,
       remote=target_host,
   )
 ```
