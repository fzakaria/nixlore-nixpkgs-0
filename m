From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Wed, 29 Apr 2026 21:54:03 +0000
Message-ID: <513847.c4347819022@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4347819022
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for your patch: `/var/lib/openbao` is a symlink to `/var/lib/private/openbao`, also because of `DynamicUser=true`.

Meaning with `plugin_directory = "/var/lib/openbao/plugins";`, OpenBao extracts the plugin to `/var/lib/openbao/plugins` without issue. But then, when it tries to load the same plugin, it follows the symlink, as a safety check, and arrives at `/var/lib/private/openbao/plugins/$whatever`, which is outside of `/var/lib/openbao/plugins`.

You should be able to fix this without a patch by simply setting `plugin_directory` to `/var/lib/private/openbao/plugins`.

This is something we may want to document on https://wiki.nixos.org. A full example with explainations for using plugins would be great to have. As of now, there is no OpenBao wiki page.
