From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: add options for all secret files
Date: Thu, 21 Aug 2025 13:17:59 +0000
Message-ID: <429983.c3210574146@nixpkgs.nixlore.dev>
In-Reply-To: <429983@nixpkgs.nixlore.dev>
References: <429983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429983#issuecomment-3210574146
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would actually break my current use of the module. I'm not sure why we need all this complexity when `EnvironmentFile` will do everything we need? Maybe just renaming `adminCredentialsFile` to more clearly name that it's passed to `EnvironmentFile`. 

pgpass requiring the hostname:port really negates its value over specifying the database URL in an env, in my opinion. You can't change one without the other.

EnvironmentFile doesn't require you to mess with permissions, since it's read by systemd.

Here's what I currently have:

```nix
age.secrets."miniflux-secrets.env".file = ./secrets.env.age;

services.miniflux = {
  enable = true;
  adminCredentialsFile = config.age.secrets."miniflux-secrets.env".path;
};
```

Where the env file has

```sh
ADMIN_PASSWORD=
DATABASE_URL=
OAUTH2_CLIENT_SECRET=
```
