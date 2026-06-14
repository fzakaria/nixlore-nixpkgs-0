From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart: Add extraConfig option
Date: Sun, 14 Jun 2026 00:29:11 +0000
Message-ID: <531484.c4700221139@nixpkgs.nixlore.dev>
In-Reply-To: <531484@nixpkgs.nixlore.dev>
References: <531484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531484#issuecomment-4700221139
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your case would be covered using `services.stalwart.settings`

For example, I have this in my configuration:

```
services = {
  stalwart = {
    settings = {
      auth = {
        dkim = {
          sign = [
            {
              "if" = "listener != 'smtp'";
              "then" = "['rsa', 'ed25519']";
            }
            {
              "else" = false;
            }
          ];
        };
     };
     ...
  };
};
```

Additionally, since you taking the generated toml and just appending text to it. It's possible to introduce invalid toml and stalwart will not start.
