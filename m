From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 18:20:53 +0000
Message-ID: <446307.c3344070875@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3344070875
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I have seen, the idiomatic way to make `/var/lib/crowdsec` and `/etc/crowdsec` accessible to the service, is to use the systemd service options `StateDirectory` and `ConfigurationDirectory`. This would replace `ReadWritePaths` and the tmpfile rules for `rootDir` and `confDir` as systemd will create those dirs automatically. I have set it like this: 
```nix
systemd.services.crowdsec.serviceConfig = {
  StateDirectory = "crowdsec";
  StateDirectoryMode = "0750";
  ConfigurationDirectory = "crowdsec";
  ConfigurationDirectoryMode = "0750";
};
```
