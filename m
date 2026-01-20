From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tor: Issue with unix-socket targeting onion services.
Date: Tue, 20 Jan 2026 15:27:24 +0000
Message-ID: <481673.c3773452703@nixpkgs.nixlore.dev>
In-Reply-To: <481673@nixpkgs.nixlore.dev>
References: <481673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481673#issuecomment-3773452703
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Right, we should [prefix BindPaths= with -](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html):
> 
> This doesn't really solve the problem. Because now if one of the paths is "late" it will never become available.

Yes, I agree. And both your previous setup and `JoinsNamespaceOf=` solve that by sharing a parent directory.

> > So, maybe the most reliable and less disruptive way is for myservice to put (directly or with a bind mount) its socket in /tmp and to use (not tested but that's the idea):
> 
> I don't like this solution. `JoinsNamespaceOf` is quite invasive. And for example I don't want my nginx (which serves much more than just Tor) to be in the Tor namespace.

Do we have a shared understanding here that since `tor.service` does not set `PrivateNetwork=true` nor any `NetworkNamespacePath=`, `PrivateIPC=`, or `IPCNamespacePath=`, then `JoinsNamespaceOf=["tor.service"]` [would only share mount namespaces, of only two directories: `/tmp` and `/var/tmp`](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#JoinsNamespaceOf=), and not all the mount namespaces nor other namespaces?

> I think overall the best option is unfortunately letting the user deal with it. The use cases and setups are so varied that I'm not convinced that we can automagically do a good job. So I see the main options as either remove the sandboxing or just force the user to poke their own hole in it.

I'd like (I think like you) to avoid removing the sand-boxing as it would really put `Tor` and `Nginx` in the same (host) mount namespaces.
Forcing the user to poke their own hole is fine with me considering the problem you reported here.
The documentation can suggest sharing a persistent parent directory or using `JoinsNamespaceOf=`. 

> We can add an explicit note in the docs. And while no one reads the docs the error was at least pretty obvious and consistent. With this new change the error is very unpredictable as it triggers only with unlucky timing or a socket recreation.

I fully agree.

> I'm quite happy with this system. But I don't think it is easy to automatically generalize. The only real "downside" with this system is that it requires the extra intermediate folder. I need this anyway because nginx doesn't support socket passing from systemd but some services wouldn't need it otherwise. (Although in those cases you can probably also get away with binding the socket directly as it will only be recreated when the socket unit itself is restarted). But either way creating a wrapper directory is a small cost to pay.

AFAIU `JoinsNamespaceOf=` is used by some to do kinda the same: https://github.com/systemd/systemd/issues/7253#issuecomment-398077327
