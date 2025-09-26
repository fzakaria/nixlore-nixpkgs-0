From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Fri, 26 Sep 2025 16:22:04 +0000
Message-ID: <445342.c3339458999@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3339458999
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, I'm getting
> 
> > FATA[2025-09-26T16:06:39+02:00] while loading configuration file: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory
> 
> after just executing `crowdsec`.

I think you're confusing the config file with the lapi credentials file:
- When executing `crowdsec`, it needs an existing configuration file, either at the default location (`/etc/crowdsec/config.yaml`), or by specifying where it is (`crowdsec -c ./my-config-file.yaml`)
- In the `config.yaml` file, if `api.client.credentials_path` is set (to a path somewhere), it seems that `crowdsec` either reads the file's contents (if it exists) or creates it (with a generated password)
  - If the path points to a read-only location (like `/etc/crowdsec/local_api_credentials.yaml` on NixOS), the `crowdsec` service fails because it cannot write the file
    - The upstream default location can point to inside `/etc` because in most distros this path is not read-only

To resume the flow of what I suggested:
- We set `services.crowdsec.settings.lapi.credentialsFile` to somewhere the service has write permissions (and will not be deleted when the service is stopped)
  - This will set the `api.client.credentials_path` in the generated config file
- The `crowdsec` service starts and reads the generated config file (specified by the `-c` argument)
- It find no file at the credentials path location so it creates one
- `crowdsec` is running ✅
- `...`
- We restart the service
- It now finds a file at the credentials path, it reads its contents
- `crowdsec` is running ✅
