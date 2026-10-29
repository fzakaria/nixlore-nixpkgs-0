From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: healthchecks 4.4: django rejects `EMAIL_HOST_PASSWORD`
Date: Thu, 29 Oct 2026 02:05:00 +0000
Message-ID: <571104.c6485868736@nixpkgs.nixlore.dev>
In-Reply-To: <571104@nixpkgs.nixlore.dev>
References: <571104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571104#issuecomment-6485868736
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream already has concept of loading secrets from disk, so previous approach is not necessary [1]. Each secret/token/password configuration already includes a corresponding `_FILE` configuration.

```
DB_PASSWORD
DB_PASSWORD_FILE
...
DISCORD_CLIENT_SECRET
DISCORD_CLIENT_SECRET_FILE
...
GITHUB_CLIENT_SECRET
GITHUB_CLIENT_SECRET_FILE
```

So just need to remove the hardcoded secrets management in `local_settings.py` of package.

[1] https://healthchecks.io/docs/self_hosted_configuration/
