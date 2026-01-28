From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Wed, 28 Jan 2026 11:03:00 +0000
Message-ID: <471684.c3810633147@nixpkgs.nixlore.dev>
In-Reply-To: <471684@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#issuecomment-3810633147
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

with the settings option, you can specify a port that should be used locally, by default in this module it is: `services.websurfx.settings.port = "4567";`
The nginx option creates a reverse proxy to the port: sub.domain.tld -> localhost:4567
(`services.websurfx.localDomain` -> `http://localhost:${services.websurfx.settings.port}`)

Without the module and these setting, running the websurfx binary would run the webserver on 8080, which would be perfect for e.g. containers but conflicted with other webservices that I had enabled.

I'm sorry if it sounds confusing. Basically, it lets you specify a backend port and puts a website on the specified domain.
