From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: healthchecks 4.4: django rejects `EMAIL_HOST_PASSWORD`
Date: Thu, 29 Oct 2026 01:40:38 +0000
Message-ID: <571104.c6485517290@nixpkgs.nixlore.dev>
In-Reply-To: <571104@nixpkgs.nixlore.dev>
References: <571104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571104#issuecomment-6485517290
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran into same issue while installing my own healthchecks instance.

```nix
services.healthchecks = {
  enable = true;
  settings = {
    EMAIL_HOST = "mx.example.com";
    EMAIL_HOST_PASSWORD_FILE = "/path/to/mail_host_pass";
  };    
};
```

Will use similar approach I did for kavita -- https://github.com/NixOS/nixpkgs/pull/558963

1. remove existing secrets management in package
2. new nixos module option: `services.healthchecks.credentials`
2. load secrets from _files_ in `credentials` options into systemd `LoadCredential`
