From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea service module proposal: Add "openFirewall" support
Date: Wed, 14 Oct 2026 15:19:53 +0000
Message-ID: <574024.c6171754454@nixpkgs.nixlore.dev>
In-Reply-To: <574024@nixpkgs.nixlore.dev>
References: <574024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574024#issuecomment-6171754454
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what you mean by "the ssh part". I currently use the following to ensure that Gitea advertises whatever custom port I have previously configured (and opened) for OpenSSH:
```nix
services.gitea.SSH_PORT = builtins.head config.services.openssh.ports;
```
This means that the SSH port is already being taken care of.

Gitea's HTTP_PORT concerns me more, because no other service knows of it or attempts to ensure a firewall opening. To be precise: I don't use a web server like NGINX as a HTTP(S) proxy for Gitea. I expose Gitea's built-in web server directly to the world — in my case using HTTPS on some custom port.

My proposal doesn't involve any proxy server; it is limited to Gitea's own web service. If somebody were to use a proxy, they would be well advised to bind Gitea to `localhost` only, and no firewall opening is needed for that.
