From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/restic: group backups by repository
Date: Wed, 29 Oct 2025 17:17:47 +0000
Message-ID: <456723.c3462757939@nixpkgs.nixlore.dev>
In-Reply-To: <456723@nixpkgs.nixlore.dev>
References: <456723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456723#issuecomment-3462757939
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I have done in my personal configuration for now is to setup a dedicated prune "backup" that doesn't backup anything and only prunes, setting it's timer to some time after all the backups (I could probably use systemd ordering dependencies but I'm not sure about the semantics there and I'd have to manually add all backup units).
I don't think this is an ideal solution (timer hack or annoying manual dependencies), but it might be an idea to go this route and stick with a bunch of individual backup units, but make expressing dependencies between them easier (e.g. add collective units for all backups of one repo, etc).
