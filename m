From: "clarktsiory" <clarktsiory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.tailscale.serve: cannot configure HTTPS (TLS termination), only plain HTTP/TCP
Date: Sun, 28 Jun 2026 18:42:34 +0000
Message-ID: <530174.c4827040223@nixpkgs.nixlore.dev>
In-Reply-To: <530174@nixpkgs.nixlore.dev>
References: <530174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530174#issuecomment-4827040223
X-GitHub-Login: clarktsiory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to be a known Tailscale issue: https://github.com/tailscale/tailscale/issues/18381.
The status seems that there are several issues with Services 

From the documented format of the config file, the key `https:443` should be valid : https://tailscale.com/docs/reference/tailscale-services-configuration-file, the nixos module seems to allow any valid configuration.

There is an _imperative_ style workaround here: https://github.com/tailscale/tailscale/issues/17754#issuecomment-3495755680.
But it requires to run loading the raw config:
```bash
tailscale serve status -json | sed 's/\bHTTP\b/HTTPS' | tailscale serve set-raw
tailscale serve advertise svc:myapp  # && others services
```
But is is not viable because the `set-raw` command is undocumented, despite being used as workaround for related issues on the serve cli: https://github.com/tailscale/tailscale/blob/main/cmd/tailscale/cli/serve_v2.go#L379
