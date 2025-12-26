From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Fri, 26 Dec 2025 15:32:10 +0000
Message-ID: <445342.c3693020907@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3693020907
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy @jarppiko !

> `/var/lib/crowdsec` was created with too loose permissions root:root 0755

Am I understanding your sentence correctly here that you suggest to set it to `0750`? I could try to do that.

> 2. The basic config does not register the engine with Central API, I ran manually cscli capi register and stored the url, login and password to sops-nix.

Hm... so are you suggesting it would be better if the module tries to register automatically to the central api?

> cscli console enroll failed since the config cannot be written to a read-only console.yaml. I set services.crowdsec.settings.general.api.server.console_path = "/var/lib/crowdsec/state/console.yaml"; in my config.

Oh damn, that's a fair pain point. I'll change the default path.

> Should the DynamicUser=true be set if the service is dependent on state written on the disk? I think no, but I can be wrong here.

This has already removed in https://github.com/NixOS/nixpkgs/pull/446307 (would be nice if you could try this out :))

> I have no idea how the GeoLite2 db should end up the to the desired location. Maybe crowdsec should download it, but it has not. At this point I decided to take a break...

Tbh. I couldn't really find a solution for this but I probably didn't look enough into it.
I just found this package <https://app.crowdsec.net/hub/author/crowdsecurity/configurations/geoip-enrich> maybe this is going to fix the issue? I'll see and try.

Thank you for the detailed information!
