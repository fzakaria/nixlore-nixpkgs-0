From: "kevinholtkamp" <kevinholtkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/authelia: All secrets are globally readable in nix store
Date: Sat, 04 Jul 2026 16:27:06 +0000
Message-ID: <538350.c4883051004@nixpkgs.nixlore.dev>
In-Reply-To: <538350@nixpkgs.nixlore.dev>
References: <538350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538350#issuecomment-4883051004
X-GitHub-Login: kevinholtkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently manage my secrets manually, so as a workaround, I set the dynamic paths manually:
```
secrets.manual = true;
environmentVariables = {
  AUTHELIA_STORAGE_POSTGRES_PASSWORD_FILE = "/path/to/file";
  AUTHELIA_NOTIFIER_SMTP_PASSWORD_FILE = "/path/to/file";
};
```

But I checked the other services that I use, and they all do it as string which is evaluated at runtime:
```
services.vikunja.environmentFiles = [ "/path" ];
services.paperless.environmentFile = "/path";
services.immich.secretsFile = "/path";
services.cloudflare-ddns.credentialsFile = "/path";
services.traefik.environmentFiles = [ "/path" ];
services.lidarr.environmentFiles = [ "/path" ];
services.prowlarr.environmentFiles = [ "/path" ];
```

Is there a specific reason why the authelia module does it this way?
