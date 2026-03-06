From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: do not conditionalize on console.
Date: Fri, 06 Mar 2026 18:52:34 +0000
Message-ID: <480686.c4013460152@nixpkgs.nixlore.dev>
In-Reply-To: <480686@nixpkgs.nixlore.dev>
References: <480686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480686#issuecomment-4013460152
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this fixes `machinectl login`, but does not fix `machinectl shell`, it seems that shell fails on `container-shell@`

```
Mar 06 13:46:45 nixcon systemd[1]: Started User Manager for UID 0.
Mar 06 13:46:45 nixcon systemd[1]: Started Session c3 of User root.
Mar 06 13:46:45 nixcon (sh)[500]: PAM PAM failed: Module is unknown
Mar 06 13:46:45 nixcon (sh)[500]: container-shell@1.service: Failed to set up PAM session: Operation not permitted
Mar 06 13:46:45 nixcon (sh)[500]: container-shell@1.service: Failed at step PAM spawning /bin/sh: Operation not permitted
Mar 06 13:46:45 nixconaldb systemd[1]: container-shell@1.service: Deactivated successfully.
```
