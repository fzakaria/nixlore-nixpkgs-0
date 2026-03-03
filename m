From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: make it possible to use `impureEnvVars` for username and token
Date: Tue, 03 Mar 2026 19:12:16 +0000
Message-ID: <491792.c3993012075@nixpkgs.nixlore.dev>
In-Reply-To: <491792@nixpkgs.nixlore.dev>
References: <491792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491792#issuecomment-3993012075
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create a `env` file with your Factorio token and username. Like the following:

```env
NIX_FACTORIO_USERNAME=my_factorio_username
NIX_FACTORIO_TOKEN=my_factorio_token
```

Then add the path of the `env` file to your `nix-daemon` on nixos you would do it like this:

```nix
{
  systemd.services.nix-daemon.serviceConfig.EnvironmentFile = "/path/to/env/file";
}
```
