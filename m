From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add option to prune all volumes when auto pruning
Date: Wed, 15 Apr 2026 13:32:39 +0000
Message-ID: <508604.r4113980864@nixpkgs.nixlore.dev>
In-Reply-To: <508604@nixpkgs.nixlore.dev>
References: <508604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508604#pullrequestreview-4113980864
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit unfortunate that the whole feature doesn't have any reasonable test, so I'd appreciate having at least a test-case for the volume cleanup.

Something along the lines of

```
In [2]: docker.succeed("docker volume list")
docker: must succeed: docker volume list
docker: waiting for the VM to finish booting
docker: Guest shell says: b'Spawning backdoor root shell...\n'
docker: connected to guest root shell
docker: (connecting took 0.00 seconds)
docker: (finished: waiting for the VM to finish booting, in 0.00 seconds)
docker: (finished: must succeed: docker volume list, in 0.19 seconds)
Out[2]: 'DRIVER    VOLUME NAME\n'

In [3]: docker.succeed("docker volume create foobar")
docker: must succeed: docker volume create foobar
docker: (finished: must succeed: docker volume create foobar, in 0.04 seconds)
Out[3]: 'foobar\n'

In [4]: docker.succeed("docker volume list")
docker: must succeed: docker volume list
docker: (finished: must succeed: docker volume list, in 0.03 seconds)
Out[4]: 'DRIVER    VOLUME NAME\nlocal     foobar\n'

In [5]: docker.succeed("systemctl start -v docker-prune")
docker: must succeed: systemctl start -v docker-prune
docker # [   47.827588] systemd[1]: Starting Prune docker resources...
docker # [   47.874288] docker[1065]: Total reclaimed space: 0B
docker # [   47.909563] docker[1072]: Deleted Volumes:
docker # [   47.910876] docker[1072]: foobar
docker # [   47.911460] docker[1072]: Total reclaimed space: 0B
docker # [   47.913270] systemd[1]: docker-prune.service: Deactivated successfully.
docker # [   47.915060] systemd[1]: Finished Prune docker resources.
docker: (finished: must succeed: systemctl start -v docker-prune, in 0.14 seconds)
Out[5]: 'Apr 15 13:29:25 docker systemd[1]: Starting Prune docker resources...\nApr 15 13:29:25 docker docker[1065]: Total reclaimed space: 0B\nApr 15 13:29:25 docker docker[1072]: Deleted Volumes:\nApr 15 13:29:25 docker docker[1072]: foobar\nApr 15 13:29:25 docker docker[1072]: Total reclaimed space: 0B\nApr 15 13:29:25 docker systemd[1]: docker-prune.service: Deactivated successfully.\nApr 15 13:29:25 docker systemd[1]: Finished Prune docker resources.\n'

In [6]: docker.succeed("docker volume list")
docker: must succeed: docker volume list
docker: (finished: must succeed: docker volume list, in 0.04 seconds)
Out[6]: 'DRIVER    VOLUME NAME\n'
```

is fine (recorded in an interactive session, doesn't actually check for the volume list being empty).
