From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: add option to retrieve generated config file
Date: Tue, 13 Jan 2026 16:22:30 +0000
Message-ID: <465448.c3745238761@nixpkgs.nixlore.dev>
In-Reply-To: <465448@nixpkgs.nixlore.dev>
References: <465448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465448#issuecomment-3745238761
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue I'm trying to solve is that you can use the settings option but get the config file path for headplane. Currently you have to do something like this. So you take the settings and generate your own config file. The extra fields are only needed if validation is enabled. 

```nix
headplane = {
  headscale = {
    url = "https://${headscale_fqdn}";
    config_path = "${(pkgs.formats.yaml {}).generate "headscale.yml" (
      lib.recursiveUpdate
      config.services.headscale.settings
      {
        tls_cert_path = "/dev/null";
        tls_key_path = "/dev/null";
        policy.path = "/dev/null";
      }
    )}";
    config_strict = true;
  };
};
```

This shouldn't interfere, in the case where you set your own path it should output that path instead of the generated one.
