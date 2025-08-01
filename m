From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kanidm_1_7: init at 1.7.1
Date: Fri, 01 Aug 2025 20:27:42 +0000
Message-ID: <430205.c3145690676@nixpkgs.nixlore.dev>
In-Reply-To: <430205@nixpkgs.nixlore.dev>
References: <430205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430205#issuecomment-3145690676
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test also failed. Marked as draft until I can return to this. If others have suggestions or want to fix the failure, feel free to commit on this PR.

```
vm-test-run-kanidm-aarch64-linux> server # [   17.146268] kanidmd[815]: 00000000-0000-0000-0000-000000000000 INFO     ｉ [info]: Starting Kanidmd | version: 1.7.0
vm-test-run-kanidm-aarch64-linux> client # [   16.890254] dhcpcd[762]: DUID 00:01:00:01:30:1f:dd:74:52:54:00:12:34:56
vm-test-run-kanidm-aarch64-linux> client # [   16.899832] dhcpcd[762]: eth0: IAID 00:12:34:56
vm-test-run-kanidm-aarch64-linux> server # [   17.164397] kanidmd[815]: 00000000-0000-0000-0000-000000000000 WARN     🚧 [warn]: WARNING: /nix/store/v0qw41p0f1vdr2zfqzp3s7lrgj3d0h4w-server.toml has 'everyone' permission bits in the mode. This could be a security risk ...
vm-test-run-kanidm-aarch64-linux> client # [   16.906903] dhcpcd[762]: eth0: adding address fe80::5054:ff:fe12:3456
vm-test-run-kanidm-aarch64-linux> server # [   17.194441] kanidmd[815]: 00000000-0000-0000-0000-000000000000 INFO     ｉ [info]: Running in server mode ...
vm-test-run-kanidm-aarch64-linux> server # [   17.211686] dhcpcd[763]: eth0: carrier acquired
vm-test-run-kanidm-aarch64-linux> client # [   16.923329] kanidm_unixd[815]: 00000000-0000-0000-0000-000000000000 INFO     ｉ [info]: Generated new HSM pin
vm-test-run-kanidm-aarch64-linux> server # [   17.225480] kanidmd[815]: 00000000-0000-0000-0000-000000000000 WARN     🚧 [warn]: WARNING: /nix/store/n5kbcqvxszkvjsd51xkbhz77d6vngjc9-snakeoil-certs/snakeoil.key has 'everyone' permission bits in the mode. This could be a security risk ...
vm-test-run-kanidm-aarch64-linux> server # [   17.262077] kanidmd[815]: 00000000-0000-0000-0000-000000000000 INFO     ｉ [info]: Starting kanidm with configuration: address: [::]:443, domain: acme.test, ldap address: [::1]:636, origin: https://acme.test/ admin bind path: /run/kanidmd/sock, thread count: 1, dbpath: /var/lib/kanidm/kanidm.db, arcsize: AUTO, max request size: 262144b, http client address info: none, ldap client address info: none, with TLS: true, online_backup: enabled: true - schedule: 00 22 * * * versions: 0 path: /var/lib/kanidm/backups, integration mode: false, console output format: Text log_level: inforole: write replica, replication: disabled, otel_grpc_url: None
vm-test-run-kanidm-aarch64-linux> server # [   17.363751] dhcpcd[763]: DUID 00:01:00:01:30:1f:dd:74:52:54:00:12:34:56
vm-test-run-kanidm-aarch64-linux> server # [   17.376758] systemd[1]: Started kanidm identity management daemon.
vm-test-run-kanidm-aarch64-linux> server # [   17.391455] kanidmd[815]: 00000000-0000-0000-0000-000000000000 ERROR    🚨 [error]: Failed to configure TLS acceptor | err: Custom { kind: Other, error: "Private key minimums were not met: \"TLS Private Key Format not understood\"" }
vm-test-run-kanidm-aarch64-linux> server # [   17.422654] kanidmd[815]: 00000000-0000-0000-0000-000000000000 ERROR    🚨 [error]: Failed to start server core!
```
