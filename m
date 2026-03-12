From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 12 Mar 2026 02:34:34 +0000
Message-ID: <478109.c4043489462@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-4043489462
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setuid` works fine when `nspawn` container tests are run interactively as well.

i actually found myself having mixed feelings about that, in the sense that this made it harder to interactively reproduce those issues.

---

> The test will then print an ssh command on startup:
> 
> ```
> vm-test-run-containers-backdoor>     machine:  ssh -o User=root 192.168.1.1
> ```

i instead found:

```
SSH backdoor enabled, the machines can be accessed like this:
Note: vsocks require systemd-ssh-proxy(1) to be enabled (default on NixOS 25.05 and newer).
    server:  ssh -o User=root -o ProxyCommand="socat - UNIX-CLIENT:/run/systemd/nspawn/unix-export/server/ssh" bash
```

... that is to say, looking for the `vm-test-run-containers-backdoor>` prefix in the output turned out not productive there.
maybe the original post could be updated to reflect that.
