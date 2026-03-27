From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 27 Mar 2026 13:34:53 +0000
Message-ID: <446307.c4142616968@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4142616968
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eihqnh I added the `crowdsec` wrapper to `PATH` now. Does that work for you?

unfortunately no
```
root@aliyun-beijing ~ [1]# cscli explain                                         --log "conn19:34 [30/1984]
                           ocal: udp://12.12.12.12:11010, remote: udp://46.11.22.123:14947, err: wait resp error:
wait handshake timeout: Elapsed(())"                                         --type easytier --crowdsec /run/current-system/sw/bin/crowdsec
Failed to start transient service unit: Access denied

Error: cscli explain: fail to run crowdsec for test: exit status 1
root@aliyun-beijing ~ [1]# cscli explain                                         --log "conn19:34 [30/1984]
                           ocal: udp://12.12.12.12:11010, remote: udp://46.11.22.123:14947, err: wait resp error:
wait handshake timeout: Elapsed(())"                                         --type easytier

Error: cscli explain: fail to run crowdsec for test: exec: "crowdsec": executable file not found in $PATH
```
