From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration: hangs while using pasta with rootless oci-container
Date: Fri, 15 May 2026 05:45:46 +0000
Message-ID: <429068.c4457225711@nixpkgs.nixlore.dev>
In-Reply-To: <429068@nixpkgs.nixlore.dev>
References: <429068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429068#issuecomment-4457225711
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hang occurs because sdnotify = "healthy" causes systemd to block until the container's healthcheck passes. If the healthcheck fails permanently, nixos-rebuild hangs indefinitely.

In the specific case of misskey, the image's /misskey/healthcheck.sh script is hardcoded to look for the port in /misskey/.config/default.yml. If the config is mounted to a different path (even if MISSKEY_CONFIG_YML is set correctly for the app), the healthcheck script fails to find the port, defaults to checking port 80, and remains unhealthy forever.



## How to fix:

Ensure the container's internal healthcheck can pass. For this specific misskey setup, mount the config exactly where the healthcheck script expects it:

```nix
volumes = [
  "${config.vaultix.secrets.misskey.path}:/misskey/.config/default.yml:ro"
  # ...
];
environment = {
  MISSKEY_CONFIG_YML = "default.yml";
  # ...
};
```

Alternatively, override the healthcheck command directly via extraOptions to bypass the buggy script:

```
extraOptions = [
  "--health-cmd=curl -Sfso/dev/null http://localhost:3012/healthz"
];
```

I will close this issue as the hang is the expected systemd behavior when a required healthy notification is never received due to an invalid container configuration.
