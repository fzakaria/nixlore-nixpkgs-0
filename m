From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autossh-ng: init: autossh without autossh
Date: Sat, 21 Feb 2026 19:54:52 +0000
Message-ID: <490769.c3939330399@nixpkgs.nixlore.dev>
In-Reply-To: <490769@nixpkgs.nixlore.dev>
References: <490769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490769#issuecomment-3939330399
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've modified my version of the module to have this `ExecStart`:

- It adds the two suggested options,
- Splits it across multiple lines for readability, and
- Moves the `extraArguments` to before the `destination` because that's what the man page says and I have vague memories of this being required in some cases.

```
            ExecStart = ''
              ${pkgs.openssh}/bin/ssh \
                -o "UserKnownHostsFile /dev/null" \
                -o "StrictHostKeyChecking no" \
                -o "ServerAliveInterval 30" \
                -o "ServerAliveCountMax 3" \
                -o "ExitOnForwardFailure yes" \
                -N \
                ${s.extraArguments} \
                ${s.destination}
            '';
```

This seems to work, but I haven't done any real stress testing.  I'll report back in a few days on how solid this is.
