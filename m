From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 23 Oct 2025 20:58:43 +0000
Message-ID: <440052.rc2457324450@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2457324450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
> @@ -0,0 +1,229 @@
> [...]
> +          CONCOURSE_POSTGRES_PORT = toString config.services.postgresql.settings.port;
> +          CONCOURSE_POSTGRES_SOCKET = "/var/run/postgresql";
> +          CONCOURSE_POSTGRES_HOST=127.0.0.1 # default
> +          CONCOURSE_POSTGRES_DATABASE=atc   # default
> +          CONCOURSE_POSTGRES_USER=my-user
> +          CONCOURSE_POSTGRES_PASSWORD=my-password
> +          CONCOURSE_TSA_HOST_KEY=/etc/concourse/host-key
> +          CONCOURSE_TSA_AUTHORIZED_KEYS=/etc/concourse/authorized_worker_keys.pub

```suggestion
          CONCOURSE_POSTGRES_PORT = toString config.services.postgresql.settings.port;
          CONCOURSE_POSTGRES_SOCKET = "/var/run/postgresql";
          CONCOURSE_TSA_HOST_KEY = "/etc/concourse/host-key";
          CONCOURSE_TSA_AUTHORIZED_KEYS = "/etc/concourse/authorized_worker_keys.pub";
```
Please put the defaults under default
