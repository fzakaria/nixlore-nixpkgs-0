From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 25 Dec 2025 18:20:18 +0000
Message-ID: <440052.rc2647202564@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2646941589@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2646941589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2647202564
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
> @@ -0,0 +1,216 @@
> [...]
> +          CONCOURSE_POSTGRES_DATABASE = cfg.postgres.database;
> +          CONCOURSE_POSTGRES_USER = cfg.postgres.user;
> +          CONCOURSE_POSTGRES_PASSWORD = cfg.postgres.password;
> +          CONCOURSE_SESSION_SIGNING_KEY = cfg.sessionSigningKey;
> +          CONCOURSE_TSA_BIND_IP = cfg.tsa.bindIP;
> +          CONCOURSE_TSA_BIND_PORT = toString cfg.tsa.bindPort;
> +          CONCOURSE_TSA_HOST_KEY = cfg.tsa.hostKey;
> +          CONCOURSE_TSA_AUTHORIZED_KEYS = cfg.tsa.authorizedKeys;

I don't think that is a good idea. If all these options become flattened in a freeform module, we lose the hierarchy of options (tsa, postgres, network). Unlike packages such as forgejo, all concourse options are fed in as environment variables or flags. It also doesn't make this work any easier since we still need to write out type restrictions for the environment variables.

If furthermore we let the user pass in postgres options via the environment and not handle it ourselves, we lose the sensible default of using the system's postgres server.

In the Part 2 of RFC 42, the document recommends structuring the options in a format that maximizes discoverability. I believe this is a sensible default for operating a web node.
