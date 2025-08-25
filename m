From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-badger: init at 1.2.0
Date: Mon, 25 Aug 2025 13:55:53 +0000
Message-ID: <436769.c3220388049@nixpkgs.nixlore.dev>
In-Reply-To: <436769@nixpkgs.nixlore.dev>
References: <436769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436769#issuecomment-3220388049
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you plan to use this with traefik? I'm wondering if we should start a pattern of traefikPlugins since these are all just sources. I've got another plugin I've started using that could go there too. e.g. maybe it's best to build the infrastructure for declarative plugin management with nix provided sources?

I'm currently working on implementing something like this: https://community.traefik.io/t/how-to-install-run-plugin-from-file-offline/23597/2, which IMO would be a much better way to manage traefik plugins overall. This way we can pull traefik plugins into the Nix ecosystem and manage the versions declaratively.

Edit:
Also, since each package knows its `<plugin owner>` (via `pkgs.<name>.owner`), we can make the correct folder structure in traefik.
