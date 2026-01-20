From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tor: Issue with unix-socket targeting onion services.
Date: Tue, 20 Jan 2026 09:40:50 +0000
Message-ID: <481673.c3771928925@nixpkgs.nixlore.dev>
In-Reply-To: <481673@nixpkgs.nixlore.dev>
References: <481673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481673#issuecomment-3771928925
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox , thanks a lot for spotting this problem.
   
> - If the socket is re-created it will become inaccessible.

This reminds me of what happens with X.501certificates automatically regenerated with ACME,
where one has to set:
```nix
security.acme.certs.${domain}.postRun = "systemctl restart nginx"; 
```
otherwise `nginx` continues to use the old (possibly expired) certificate.
So one could do:
```
systemd.services.myservice.serviceConfig.ExecStartPost = "do-something-that-waits-for-the-socket-to-appear";
systemd.services.myservice.serviceConfig.ExecStartPost = "-${pkgs.systemd}/bin/systemctl restart tor.service";
```
But restarting `tor` sounds overkill.

> - Tor can't be started if any of the UNIX sockets are not available, which may result in a single service having issues affecting all services. (It may be best to start Tor to serve N-1 sockets even if 1 socket isn't available).

Right, we should [prefix `BindPaths=` with `-`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html):

>  Each bind mount definition may be prefixed with "-", in which case it will be ignored when its source path does not exist. 

Alas, mounting the parent directory may prove as unreliable if it's also an ephemeral directory as `/run/myservice/`. 

So, maybe the most reliable and less disruptive way is for `myservice` to put (directly or with a bind mount) its socket in `/tmp` and to use (not tested but that's the idea):
```nix
systemd.services.myservice = {
  unitConfig.JoinsNamespaceOf = [ "tor.service" ];`
  serviceConfig = {
    PrivateTmp=true;
  };
};
```
WDYT?
