From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: doesn't work anymore
Date: Sun, 03 Aug 2025 21:30:09 +0000
Message-ID: <430433.c3148711073@nixpkgs.nixlore.dev>
In-Reply-To: <430433@nixpkgs.nixlore.dev>
References: <430433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430433#issuecomment-3148711073
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the root cause, but I have a fix.

Setting these environment variables to better match the [upstream defaults](https://docs.openwebui.com/getting-started/env-configuration#directories) worked for me.  I deleted my entire state directory while debugging (on purpose), I'm not sure if that is a necessary step too.
```nix
services.open-webui.environment = {
  FRONTEND_BUILD_DIR = "${config.services.open-webui.stateDir}/build";
  DATA_DIR = "${config.services.open-webui.stateDir}/data";
  STATIC_DIR = "${config.services.open-webui.stateDir}/static";
};
```
These will override the service defaults:

<https://github.com/NixOS/nixpkgs/blob/94def634a20494ee057c76998843c015909d6311/nixos/modules/services/misc/open-webui.nix#L92-L93>

I would open a pull-request but I have no idea how to handle existing installations without data loss.

I attempted lossless solutions such as setting the database path explicitly with `DATABASE_URL = "sqlite:///webui.db";` and `DATABASE_URL = "sqlite:///${config.services.open-webui.stateDir}/webui.db";`, but those did not work.
