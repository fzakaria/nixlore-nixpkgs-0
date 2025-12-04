From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: using withPlugins fails update on new caddy version
Date: Thu, 04 Dec 2025 19:27:47 +0000
Message-ID: <450289.c3613999145@nixpkgs.nixlore.dev>
In-Reply-To: <450289@nixpkgs.nixlore.dev>
References: <450289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450289#issuecomment-3613999145
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone landing here looking for a workaround. I found it's fairly straightforward to add plugins manually (based on upstream instructions) and just override the caddy src and vendorHash.

Get caddy's `main.go`:
```sh
cat $(nix-build "<nixpkgs>" -A caddy.src)/cmd/caddy/main.go > main.go
```
Add plugins you want to use to the imports in main.go.

Generate the `go.mod` and `go.sum`:
```sh
nix-shell -p "go" --run 'go mod init caddy && go mod tidy'
```
`package.nix`
```nix
{
  caddy,
}:
caddy.overrideAttrs (
  finalAttrs: prevAttrs: {
    version = "2.10.2"; # nix-instantiate --eval -E 'with import <nixpkgs> {}; caddy.version'
    src = ./.;
    vendorHash = "";
  }
)
```
The downside with this approach being the caddy version will no longer update when changed in `nixpkgs`.
But I prefer to update caddy and plugins manually than for a system build to fail at deployment.
