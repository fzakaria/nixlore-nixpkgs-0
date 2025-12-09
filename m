From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nzbget: configuration not respected
Date: Tue, 09 Dec 2025 09:15:43 +0000
Message-ID: <465880.c3631167680@nixpkgs.nixlore.dev>
In-Reply-To: <465880@nixpkgs.nixlore.dev>
References: <465880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465880#issuecomment-3631167680
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into the module and found this:
https://github.com/NixOS/nixpkgs/blob/d9bc5c7dceb30d8d6fafa10aeb6aa8a48c218454/nixos/modules/services/misc/nzbget.nix#L32

It seems module authors thinks that it's better not to configure this application declaratively...[back in 2019](https://github.com/NixOS/nixpkgs/pull/60019) due to file permission, stateDirectory. I also agree due to secret management as you mentioned. Honestly I'm a big fan of considering app's own settings as a state that doesn't fit in OS configurations, especially for the volatile nature of NZBGet's options.

Back to your issue, news server settings need to be `{"Server1.Name" = "news.top";}` as it's not really a section in config file. I don't see why `settings.UnrarCmd` doesn't work. Can you share the content of systemd service file?
