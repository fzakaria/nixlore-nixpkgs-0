From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ivpn-service: Add v2ray support
Date: Sat, 27 Dec 2025 20:03:36 +0000
Message-ID: <474377.c3694192841@nixpkgs.nixlore.dev>
In-Reply-To: <474377@nixpkgs.nixlore.dev>
References: <474377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474377#issuecomment-3694192841
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch on having to override the local service, forgot to do that 😅

I'm trying to run now with your latest commit but it hangs on connect (e.g. obfs4 however works fine). Does it work properly on your end?

Looking at the logs II found something interesting;
```
[v2ray ] ERROR exec.go:94:(in github.com/ivpn/desktop-app/daemon/shell.Exec): Shell exec: ip route delete 80.67.10.139/32: exec: "ip": executable file not found in $PATH
```

Looking into it a little deeper, it looks like they usually use a global constant `routeCommand`. That constant is used to figure out what executable to call to run `ip route` (mostly for cross-platform support). We override this constant in our `postPatch`, but in the v2ray code, they call `ip` directly. Since it's not in our $PATH it doesn't find it.

For now I think we can just patch the commands in `daemon/v2r/v2ray_linux.go` by hand, but I'm gonna file an issue upstream in a minute because that seems unintended.

If that works, could you split the commit for the `postPatch` changes into two? One for `replace` -> `replace-fail` (thanks for those btw) and one for the v2ray changes (just to make the diff a bit easier to read)
