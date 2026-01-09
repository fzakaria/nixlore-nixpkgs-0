From: "cubezucker" <cubezucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tandoor-recipes: django password authentication failed
Date: Fri, 09 Jan 2026 15:38:50 +0000
Message-ID: <478444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478444
X-GitHub-Login: cubezucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hi,

I updated to 25.11 this week and since then tandoor-recipes won't start. journalctl -b 0 -u tandoor-recipes.service shows "django.db.utils.OperationalError: connection to server at "127.0.0.1", port 5432 failed: FATAL:  password authentication failed for user "tandoor"".
I tried setting a new password with "ALTER USER tandoor WITH PASSWORD 'new_password';. But I can't even log in with that manually getting the same error.

My /var/lib/postgresql/17/pg_hba.conf shows METHOD "trust" for everything.

I did not alter the password or .nix before upgrading the system.


### Steps to reproduce

- Upgrade from NixOS 25.05 to 25.11

### Expected behaviour

tandoor-recipes connects to the postgresql database and starts without an issue.

### Screenshots

_No response_

### Relevant log output

```console
$ journalctl -b 0 -u tandoor-recipes.service


Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]: Running django-vite in production mode (no HMR)
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]: Traceback (most recent call last):
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:   File "/nix/store/613bgpbq8af8z8mdikc6acmb44pf9c2n-python3.13-django-5.2.9/lib/python3.13/site-packages/django/db/backends/base/base.py", line 279, in ensure_connection
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:     self.connect()
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:     ~~~~~~~~~~~~^^
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:   File "/nix/store/613bgpbq8af8z8mdikc6acmb44pf9c2n-python3.13-django-5.2.9/lib/python3.13/site-packages/django/utils/asyncio.py", line 26, in inner
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:     return func(*args, **kwargs)
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:   File "/nix/store/613bgpbq8af8z8mdikc6acmb44pf9c2n-python3.13-django-5.2.9/lib/python3.13/site-packages/django/db/backends/base/base.py", line 256, in connect
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:     self.connection = self.get_new_connection(conn_params)
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:                       

[...]

Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:   File "/nix/store/613bgpbq8af8z8mdikc6acmb44pf9c2n-python3.13-django-5.2.9/lib/python3.13/site-packages/django/db/backends/postgresql/base.py", line 332, in get_new_connection
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:     connection = self.Database.connect(**conn_params)
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:   File "/nix/store/nrylja6psrbvzd3mmj90c7n8f54g77a6-python3.13-psycopg2-2.9.11/lib/python3.13/site-packages/psycopg2/__init__.py", line 122, in connect
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]:     conn = _connect(dsn, connection_factory=connection_factory, **kwasync)
Jan 09 16:19:06 foohost tandoor-recipes-pre-start[311501]: django.db.utils.OperationalError: connection to server at "127.0.0.1", port 5432 failed: FATAL:  password authentication failed for user "tandoor"
Jan 09 16:19:07 foohost systemd[1]: tandoor-recipes.service: Control process exited, code=exited, status=1/FAILURE
Jan 09 16:19:07 foohost systemd[1]: tandoor-recipes.service: Failed with result 'exit-code'.
Jan 09 16:19:07 foohost systemd[1]: Failed to start Tandoor Recipes server.
Jan 09 16:19:07 foohost systemd[1]: tandoor-recipes.service: Consumed 4.926s CPU time, 230.9M memory peak, 68.4K incoming IP traffic, 4.3K outgoing IP traffic.
Jan 09 16:19:07 foohost systemd[1]: tandoor-recipes.service: Scheduled restart job, restart counter is at 30.

--

$ /var/lib/postgresql/17/pg_hba.conf

# TYPE  DATABASE        USER            ADDRESS                 METHOD

# "local" is for Unix domain socket connections only
local   all             all                                     trust
# IPv4 local connections:
host    all             all             127.0.0.1/32            trust
# IPv6 local connections:
host    all             all             ::1/128                 trust
# Allow replication connections from localhost, by a user with the
# replication privilege.
local   replication     all                                     trust
host    replication     all             127.0.0.1/32            trust
host    replication     all             ::1/128                 trust

--

$ tandoor.nix

{ config, pkgs, lib, ...}:

#let
#  postpw = builtins.readFile "/persist/tandoor/postgres.env";
#in

{
  users.groups.tandoor-recipes.members = [ "nginx" ];

  services.postgresql = {
    enable = true;
    ensureDatabases = [ "tandoor" ];
    ensureUsers = [{
      name = "tandoor";
      ensureDBOwnership = true;
      # Passwort must be set initially
      # sudo -u postgres psql -c "ALTER USER tandoor WITH PASSWORD 'password';"
    }];
  };

  services.tandoor-recipes = {
    enable = true;
    port = 8111;
    address = "127.0.0.1";
    #user = "tandoor-recipes";
    #group = "tandoor-recipes";
    extraConfig = {
      # random secret key, use for example `base64 /dev/urandom | head -c50` to generate one
      SECRET_KEY_FILE = "/persist/tandoor/secret.env";
      # allowed hosts (see documentation), should be set to your hostname(s) but might be * (default) for some proxies/providers
      ALLOWED_HOSTS = "tandoor.example.com";
      # add only a database password if you want to run with the default postgres, otherwise change settings accordingly
      DB_ENGINE = "django.db.backends.postgresql";
      #POSTGRES_HOST = "db_recipes";
      POSTGRES_HOST = "127.0.0.1";
      POSTGRES_DB = "tandoor";
      POSTGRES_PORT = "5432";
      POSTGRES_USER = "tandoor";
      POSTGRES_PASSWORD = "password";
      # MEDIA_ROOT = "/var/lib/tandoor-recipes"
      EMAIL_HOST = "mail.example.com";
      EMAIL_PORT = 465;
      EMAIL_HOST_USER = "no-reply@example.com";
      EMAIL_HOST_PASSWORD_FILE = "/persist/tandoor/mail.env";
      EMAIL_USE_TLS = 1;
      # email sender address (default 'webmaster@localhost')
      DEFAULT_FROM_EMAIL = "no-reply@example.com";
    };
  };

  services.nginx.virtualHosts = {
    "tandoor.example.com" = {
      enableACME = true;
      forceSSL = true;
      locations = {
        "/" = {
          proxyPass = "http://127.0.0.1:8111";
          proxyWebsockets = true;
        };
        "/media/".alias = "/var/lib/tandoor-recipes/";
      };
    };
  };
}

```

### Additional context

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.3202.30a3c519afcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - nixpkgs: `/nix/store/2ax5fc7s1w96xkav8kjmp29g9gb1sd1y-nixos-25.11/nixos`

### Notify maintainers

@jvanbruegge  @ryand56 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478444
