From: "jarppiko" <jarppiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Fri, 26 Dec 2025 14:52:37 +0000
Message-ID: <445342.c3692971724@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3692971724
X-GitHub-Login: jarppiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @nicomem 

Thank you for the initiative. I got here after searching "_crowdsec loading api client: no API client section in configuration_" :-) 

List of issues I stumbled on (I used 25.11 [`5900a0a`](https://github.com/NixOS/nixpkgs/commit/5900a0a8850cbba98e16d5a7a6ed389402dfcf4f))

#### 1. Bit loose permissions for `/var/lib/crowdsec`?

 `/var/lib/crowdsec` was created with too loose permissions `root:root 0755` . I could not figure out where the dir is actually created in the[ `crowdsec.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/crowdsec.nix), but maybe there is a good reason for the permissions. 

#### 2. The basic config does not register the engine with Central API, I ran manually `cscli capi register` and stored the url, login and password to `sops-nix`.

#### 3. Unable to enroll to console

`cscli console enroll` failed since the config cannot be written to a read-only `console.yaml`. I set `services.crowdsec.settings.general.api.server.console_path = "/var/lib/crowdsec/state/console.yaml";` in my config. 

#### 4. `crowdsec.service` has `DynamicUser=true`

Should the `DynamicUser=true` be set if the service is dependent on state written on  the disk? I think no, but I can be wrong here.  

#### 5. Default config fails since no data source has been defined

I have no idea how the GeoLite2 db should end up the to the desired location. Maybe `crowdsec` should download it, but it has not. ~~At this point I decided to take a break...~~

```log
Dec 26 16:37:53 hostname crowdsec-setup[141348]: Nothing to do, the hub index is up to date.
Dec 26 16:37:54 hostname crowdsec[141377]: time="2025-12-26T16:37:54+02:00" level=error msg="unable to open GeoLite2-City.mmdb : open /var/lib/crowdsec/state/GeoLite2-City.mmdb: no such file or directory"
Dec 26 16:37:55 hostname crowdsec[141377]: time="2025-12-26T16:37:55+02:00" level=fatal msg="crowdsec init: while loading acquisition config: no datasource enabled"
Dec 26 16:37:55 hostname systemd[1]: crowdsec.service: Control process exited, code=exited, status=1/FAILURE
```

EDIT. I added an example _acquisition_ and it started working 🚀 

```nix
services.crowdsec. localConfig.acquisitions = [
      {
        journalctl_filter = [ "_SYSTEMD_UNIT=sshd.service" ];
        labels.type = "syslog";
        source = "journalctl";
      }
    ];
```
