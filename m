From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: caddy.withPlugins + protomaps/go-pmtiles/caddy
Date: Fri, 01 Aug 2025 12:08:02 +0000
Message-ID: <430090.c3144356229@nixpkgs.nixlore.dev>
In-Reply-To: <430090@nixpkgs.nixlore.dev>
References: <430090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430090#issuecomment-3144356229
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[caddy build-info](https://github.com/caddyserver/caddy/blob/5bc2afbbb6ee5bc1537b521fd507506fd86ae43f/cmd/commandfuncs.go#L357) prints [runtime/debug.BuildInfo](https://pkg.go.dev/runtime/debug#BuildInfo). In the docs:

> Path is the package path of the main package for the binary (for example, "golang.org/x/tools/cmd/stringer").

The failure is expected since `github.com/protomaps/go-pmtiles/caddy` is a path to subdirectory, while only the main package is included in the build info.

Either we weaken the install check script a bit to only perform substring match, or disable the install check phase entirely, all Caddy plugin in a subdirectory will be affected.

IMO plugins in subdirectories are relatively rare, and I don't really think weaken the full string matching in the install check phase is a good solution, do you think lifting the `doInstallCheck` into `withPlugins` is a good answer to your problem (this is not implemented yet, but it was added a while back in #417247)? i.e.

```nix
caddy.withPlugins {
  doInstallCheck = false;
  plugins = ["github.com/protomaps/go-pmtiles/caddy@v1.28.0"];
  hash = "sha256-QVyV1PPYqQQnS531BDzp8Equ0le1AzyOHbsCjeOVlew=";
}
```
