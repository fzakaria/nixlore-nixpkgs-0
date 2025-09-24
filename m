From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak: cache unfriendly because output includes configuration file
Date: Wed, 24 Sep 2025 01:56:57 +0000
Message-ID: <445665.c3326166748@nixpkgs.nixlore.dev>
In-Reply-To: <445665@nixpkgs.nixlore.dev>
References: <445665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445665#issuecomment-3326166748
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue exists for plugins but it looks like plugins need to be part of the build:

> Keycloak uses the Quarkus framework and a re-augmentation/mutable-jar approach under the covers. This process is started when a build command is run.
> ...
> * A new closed-world assumption about installed providers is created, meaning that no need exists to re-create the registry and initialize the factories at every Keycloak startup.
> * Configuration files are pre-parsed to reduce I/O when starting the server.

Which limits things a lot, I think.
