From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: fix build
Date: Sat, 25 Jul 2026 20:23:42 +0000
Message-ID: <545722.r4780104211@nixpkgs.nixlore.dev>
In-Reply-To: <545722@nixpkgs.nixlore.dev>
References: <545722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545722#pullrequestreview-4780104211
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I know that `Popen.pid` does give you the PID, but I'm perturbed by `preexec_fn`'s seeming lack of direct replacement.
> If preexec_fn is set to a callable object, this object will be called in the child process just before the child is executed. (POSIX only)

which clashes with the comment of
```py
# Need to flush stdout before systemd-nspawn gets exec-ed.
flush=True
```
emphasis on the *before*. this `flush` looks to be executed after the `systemd-nspawn` is `exec`-ed.

can the `Popen` command be extended by something that does the flush for us?
