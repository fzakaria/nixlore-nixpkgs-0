From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: use `machinectl shell` and `systemd-run`
Date: Fri, 15 May 2026 15:56:56 +0000
Message-ID: <499574.c4461286434@nixpkgs.nixlore.dev>
In-Reply-To: <499574@nixpkgs.nixlore.dev>
References: <499574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499574#issuecomment-4461286434
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not yet found a way to make `systemd-run` work for the context of logging in as a user which is supported by `machinectl` with

```sh
machinectl shell myuser@mycontainer
```

the equivalent systemd-run command skips some of the expected user setup done during login, afaict no user activation scripts are ran and other setup that occurs during a proper login

```sh
systemd-run -q -S -M mycontainer --uid=myuser
```

`systemd-run` is useful for running scripts (that don't require the container users environment) and for a minimal shell, but is not useful if you want a more full user environment within the nspawn container.

I might be missing something to trigger the same behaviour, but I've tried many flags and read the manual and can't seem to replicate the desired behaviour of `machinectl shell` with `systemd-run -M`.
