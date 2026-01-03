From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/audit{,d}: add `package` option
Date: Sat, 03 Jan 2026 16:58:10 +0000
Message-ID: <476568.c3707200156@nixpkgs.nixlore.dev>
In-Reply-To: <476568@nixpkgs.nixlore.dev>
References: <476568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476568#issuecomment-3707200156
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anyway, which one's better?
1. via options
```nix
options.security.audit.package.default = config.security.auditd.package;
```
2. via config (but mention in the option description)
```nix
config = {
  security.audit = {
    enable = mkDefault true; # original line
    package = mkDefault config.security.auditd.package;
  };
};
```

i'll leave it to the reviewers
