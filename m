From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: use full grep path
Date: Wed, 17 Sep 2025 14:18:33 +0000
Message-ID: <443167.c3303238759@nixpkgs.nixlore.dev>
In-Reply-To: <443167@nixpkgs.nixlore.dev>
References: <443167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443167#issuecomment-3303238759
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that @TornaxO7 I copied the right line of code but then referred to the wrong settings after that. I meant `lapi` not `capi`. The link is in this config where `api.client.credentials_path` is derived from `settings.lapi.credentialsFile`: https://github.com/NixOS/nixpkgs/blob/c23193b943c6c689d70ee98ce3128239ed9e32d1/nixos/modules/services/security/crowdsec.nix#L650-L653

so if you don't set `settings.lapi.credentialsFile` then `api.client.credentials_path` is null and you get an error at derivation build time as opposed to an empty conditional check at runtime.
