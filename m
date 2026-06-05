From: "jws85" <jws85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/greetd: configuration switch from TOML to INI
Date: Fri, 05 Jun 2026 05:04:38 +0000
Message-ID: <527565.c4628396893@nixpkgs.nixlore.dev>
In-Reply-To: <527565@nixpkgs.nixlore.dev>
References: <527565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527565#issuecomment-4628396893
X-GitHub-Login: jws85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, a workaround for now is to put the greeter command all in one line; using the previous example:

```nix
{
  services.greetd.enable = true;
  services.greetd.settings = {
    default_session.command = "${pkgs.tuigreet}/bin/tuigreet --time --asterisks --remember-session";
  };
}
```

It should then output a single-line configuration value in the TOML.
