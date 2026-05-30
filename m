From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dovecot: warning asking to move global settings before `local_name` settings
Date: Sat, 30 May 2026 20:52:36 +0000
Message-ID: <525365.c4584716785@nixpkgs.nixlore.dev>
In-Reply-To: <525365@nixpkgs.nixlore.dev>
References: <525365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525365#issuecomment-4584716785
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For multiple databases where the module can't know which order you want, you can specify the order manually with a list (or again rely on the alphabetical ordering for the key in case you need to set these from somewhere else again):

```nix
"passdb" = [
  {
    _section.name = "sql";
    // more configuration
  }
  {
    _section.name = "pam";
    // more configuration
  }
];

"passdb 1-sql" = {
  _section.name = "sql";
  // more configuration
};
"passdb 2-pam" = {
  _section.name = "pam";
  // more configuration
};
```
