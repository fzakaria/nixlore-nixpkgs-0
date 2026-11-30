From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 30 Nov 2026 14:16:26 +0000
Message-ID: <552103.r6113340416@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#pullrequestreview-6113340416
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old text
This ensures that updating credentials, for instance manually provided ACME certs, will trigger a reload of the service to use them.

https://github.com/stalwartlabs/stalwart/blob/main/resources/systemd/stalwart-mail.service#L15
https://www.freedesktop.org/software/systemd/man/262/systemd.service.html#RefreshOnReload=

Edit: Never mind, this won't work anyway unless you specify `security.acme.certs.${cfg.domain}.ReloadServices = ["stalwart.service"]`.
