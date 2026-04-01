From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 01 Apr 2026 11:00:24 +0000
Message-ID: <500271.c4169254683@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4169254683
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I saw something else in your PR yesterday which I wasn't sure about the implications of and I wanted to look at more closer (your patch to the package that sets some kind of config path macro to /run/current-system/...). Because that similarly seems to me like it won't do for a normal user (especially a non-NixOS user).

We need to find a way to load data from the `mail_plugin_dir` parameter into the `CONFIG_MODULE_DIR` variable.
```
#define CONFIG_MODULE_DIR MODULEDIR"/settings”
```
