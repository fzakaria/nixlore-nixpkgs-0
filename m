From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Wed, 13 May 2026 23:03:00 +0000
Message-ID: <519655.c4445854191@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#issuecomment-4445854191
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works as expected but config options are ignored. This is probably an upstream bug but for some reason it's creating all defined keys as uppercase in the config file.

```
services.bazarr.settings.general.instance_name = "Test";
```

```
> grep -i instance_name /var/lib/bazarr/config/config.yaml
  INSTANCE_NAME: Test
```

Also if you check in the ui the settings field is blank.
