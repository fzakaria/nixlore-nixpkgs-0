From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-continuwuity: 0.5.4 -> 0.5.5
Date: Sun, 15 Feb 2026 21:28:08 +0000
Message-ID: <490830.c3905216668@nixpkgs.nixlore.dev>
In-Reply-To: <490830@nixpkgs.nixlore.dev>
References: <490830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490830#issuecomment-3905216668
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the [nixos tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/matrix/continuwuity.nix) do not pass, but it seems like that is because of the new first run experience.

Logs
```
continuwuity # [   14.600863] conduwuit[927]: 2026-02-15T21:26:55.527920Z  INFO main:start: conduwuit_service::admin::create: Creating admin room !vdVE3fjNEh6dQ8D8SC:continuwuity with version 11
continuwuity # [   14.654751] conduwuit[927]: 2026-02-15T21:26:55.582166Z  WARN main:start: conduwuit_service::migrations: Created new RocksDB database with version 18
continuwuity # [   15.158968] conduwuit[927]: ============
continuwuity # [   15.160418] conduwuit[927]: Welcome to Continuwuity 0.5.5!
continuwuity # [   15.162212] conduwuit[927]: In order to use your new homeserver, you need to create its first user account.
continuwuity # [   15.164823] conduwuit[927]: Open your Matrix client of choice and register an account on continuwuity using the registration token RMjkdoCWBafgkuqE . Pick your own username and password!
continuwuity # [   15.165953] conduwuit[927]: Nobody else will be able to register until you create an account using the token above.
continuwuity # [   15.166682] conduwuit[927]: Find a list of Matrix clients here: https://matrix.org/ecosystem/clients/
continuwuity # [   15.167346] conduwuit[927]: You have enabled open registration in your configuration! You almost certainly do not want to do this.
continuwuity # [   15.169039] conduwuit[927]: Servers with open, unrestricted registration are prone to abuse by spammers. Users on your server may be unable to join chatrooms which block open registration servers.
continuwuity # [   15.170142] conduwuit[927]: If you enabled it only for the purpose of creating the first account, disable it now, restart Continuwuity, and create the first account using the token above.
continuwuity # [   15.171272] conduwuit[927]: If you're running the server interactively, you may also create the first user through the admin console using the `users create-user` command. Press Ctrl-C to open the console.
continuwuity # [   15.172529] conduwuit[927]: If you need assistance setting up your homeserver, make a Matrix account on another homeserver and join our chatroom: https://matrix.to/#/#continuwuity:continuwuity.org
continuwuity # [   15.173693] conduwuit[927]: ============
continuwuity # [   15.174306] systemd[1]: Started Continuwuity Matrix Server.
continuwuity # [   15.174753] systemd[1]: Reached target Multi-User System.
continuwuity # [   15.175233] systemd[1]: Startup finished in 2.375s (kernel) + 12.792s (userspace) = 15.168s.
continuwuity # [   15.236029] conduwuit[927]: 2026-02-15T21:26:56.162623Z  INFO conduwuit_router::serve::plain: Listening on [0.0.0.0:6167]
continuwuity: (finished: waiting for unit continuwuity.service, in 16.58 seconds)
continuwuity: waiting for TCP port 6167 on localhost
continuwuity # Connection to localhost (127.0.0.1) 6167 port [tcp/*] succeeded!
continuwuity: (finished: waiting for TCP port 6167 on localhost, in 0.04 seconds)
(finished: subtest: start continuwuity, in 16.62 seconds)
subtest: ensure messages can be exchanged
client: must succeed: do_test >&2
client: waiting for the VM to finish booting
client: Guest shell says: b'Spawning backdoor root shell...\n'
client: connected to guest root shell
client: (connecting took 0.00 seconds)
client: (finished: waiting for the VM to finish booting, in 0.00 seconds)
continuwuity # [   17.538813] conduwuit[927]:   2026-02-15T21:26:58.465684Z ERROR conduwuit_core::error::response: Server error, error: uiaa, error_debug: uiaa, kind: Unknown, status: 500 Internal Server Error
continuwuity # [   17.540570] conduwuit[927]:     at src/core/error/response.rs:19 on conduwuit:worker ThreadId(4)
```
