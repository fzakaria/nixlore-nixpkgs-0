From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: Expose systemd service settings in module
Date: Wed, 10 Sep 2025 23:47:11 +0000
Message-ID: <436224.c3276879347@nixpkgs.nixlore.dev>
In-Reply-To: <436224@nixpkgs.nixlore.dev>
References: <436224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436224#issuecomment-3276879347
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still of the opinion that the module should change the default `LimitNOFILE` and leave everything else as-is. Main reason is because adding a module option with the sole purpose of setting `systemd.services.k3s` feels very unnecessary.

Granted, I don't think it's right for users to have to twiddle with the service directly, since they wouldn't even know of its existence without manually reviewing the module source.

However, if there are other settings (apart from `LimitNOFILE`) that users want to be able to change for this service, I support the creation of new module options to handle those specific cases. So far, I have yet to see any mention of those in this issue.
