From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/apparmor: causes `audit-rules-nixos.service` to fail
Date: Fri, 23 Jan 2026 15:07:36 +0000
Message-ID: <483085.c3790673750@nixpkgs.nixlore.dev>
In-Reply-To: <483085@nixpkgs.nixlore.dev>
References: <483085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483085#issuecomment-3790673750
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, but the error in line 2 seems to be caused by the nixpkgs module:

```
 cat /nix/store/wvrq7i4cyqfn54c05h2qra65vmn6jkf6-audit.rules/audit.rules
-D
-b 1024
-f 1
-r 0
-a exit,always -F arch=b64 -S execve -F key=exec
-a exit,always -F arch=b32 -S execve -F key=exec

-e 1
```

As line 2 is `-b 1024` which is set by `nixos/modules/security/audit.nix` on [line 19](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/audit.nix#L19)

EDIT: I tried deleting that line in my fork of nixpkgs but it then still complains about an error on line 2 (`-f 1`).

I have also tried removing both of my personal rules and still get the same error:

```
janv. 23 16:14:24 mjolnir systemd[1]: Starting Load Audit Rules...
janv. 23 16:14:24 mjolnir auditctl[445712]: No rules
janv. 23 16:14:24 mjolnir auditctl[445712]: There was an error in line 2 of /nix/store/08gwc752zjc3ak1g7q6f8myg31m20f85-audit.rules/audit.rules
janv. 23 16:14:24 mjolnir systemd[1]: audit-rules-nixos.service: Main process exited, code=exited, status=1/FAILURE
janv. 23 16:14:24 mjolnir auditctl[445721]: There was an error while processing parameters
janv. 23 16:14:24 mjolnir systemd[1]: audit-rules-nixos.service: Control process exited, code=exited, status=255/EXCEPTION
```

with

```
 cat /nix/store/08gwc752zjc3ak1g7q6f8myg31m20f85-audit.rules/audit.rules
-D
-b 1024
-f 1
-r 0

-e 1
```
