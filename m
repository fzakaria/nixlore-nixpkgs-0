From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Fri, 21 Nov 2025 13:42:55 +0000
Message-ID: <460529.c3563085617@nixpkgs.nixlore.dev>
In-Reply-To: <460529@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#issuecomment-3563085617
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that I'm reading the NC sources, does Nextcloud always send emails?

Yes it does, while looking into this I found it doesn't even check the config and just blindly sends emails (and the errors are hidden away until https://github.com/nextcloud/server/pull/56090). I only realized this later on, while doing other Nextcloud development.

I think adding these configs doesn't change anything, as they are just the default values from the server.

What we could do instead is just add the assertion to use services.nextcloud.secrets and not add any of the options in services.nextcloud.settings. Then we definitely don't interfere with anything that isn't happening upstream anyway.
