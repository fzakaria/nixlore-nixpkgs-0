From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tor: Issue with unix-socket targeting onion services.
Date: Tue, 20 Jan 2026 13:07:42 +0000
Message-ID: <481673.c3772806775@nixpkgs.nixlore.dev>
In-Reply-To: <481673@nixpkgs.nixlore.dev>
References: <481673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481673#issuecomment-3772806775
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But restarting tor sounds overkill.

Yes, I don't think we should restart Tor, at least not by default. We should have a system that just updates the socket.

> Right, we should [prefix BindPaths= with -](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html):

This doesn't really solve the problem. Because now if one of the paths is "late" it will never become available. 

> So, maybe the most reliable and less disruptive way is for myservice to put (directly or with a bind mount) its socket in /tmp and to use (not tested but that's the idea):

I don't like this solution. `JoinsNamespaceOf` is quite invasive. And for example I don't want my nginx (which serves much more than just Tor) to be in the Tor namespace.

---

I think overall the best option is unfortunately letting the user deal with it. The use cases and setups are so varied that I'm not convinced that we can automagically do a good job. So I see the main options as either remove the sandboxing or just force the user to poke their own hole in it.

We can add an explicit note in the docs. And while no one reads the docs the error was at least pretty obvious and consistent. With this new change the error is very unpredictable as it triggers only with unlucky timing or a socket recreation.

So I would recommend that we start with reverting the previous patch. Then we can consider ways to make it better in a robust way or just document the requirements for users.

---

FWIW my setup (before the socket binding patch) looked like this:

```nix
socket = "/run/my-service/unix.sock";

services.tor.relay.onionServices.my-service = {
	version = 3;
	map = [{
		port = 80;
		target.unix = socket;
	}];
};

systemd.services.tor.serviceConfig.BindPaths = [(dirOf socket)];

systemd.tmpfiles.settings."10-my-service".${dirOf socket}.d = {
	user = config.services.nginx.user;
	group = "tor";
	mode = "710";
};
```

This is a fairly common pattern I use for sockets.

1. systemd-tmpfiles creates the socket dir on startup such that only the service can write and only Tor can read.
    - I use systemd-tmpfiles because it lets me set group. But you could also use the unit's `RuntimeDirectory` with `RuntimeDirectoryPreserve` and ordering rules if you wanted.
3. Tor can startup immediately start connecting, allow Tor egress traffic, serve other services.
4. Once the socket is available and after recreation it is still present.

I'm quite happy with this system. But I don't think it is easy to automatically generalize. The only real "downside" with this system is that it requires the extra intermediate folder. I need this anyway because nginx doesn't support socket passing from systemd but some services wouldn't need it otherwise. (Although in those cases you can probably also get away with binding the socket directly as it will only be recreated when the socket unit itself is restarted). But either way creating a wrapper directory is a small cost to pay.
