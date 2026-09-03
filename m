From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Thu, 03 Sep 2026 07:12:46 +0000
Message-ID: <559197.c5522002035@nixpkgs.nixlore.dev>
In-Reply-To: <559197@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#issuecomment-5522002035
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review !

Surprisingly I did not find plugins with optional values to use as reference implementation. My attempt is thus:
- I moved it to a non-generated plugin, added an `optionalHandlers ? [w3m, pandoc, ...]` argument with working default values so that it can be overridden. `notmuch.nvim` selects a suitable one from a predefined list of preferred apps [here](https://github.com/yousefakbar/notmuch.nvim/blob/v0.4.0/lua/notmuch/handlers.lua).
- Regarding the `notmuch` dependency. I believe that it does not need to be in `propagatedBuildInputs`, but needs to be in both `checkInputs` and `runtimeDeps`. However if notmuch is not installed and configured system-wide, its use as a `runtimeDeps` here probably does not make much sense. I guess one could also configure it within a wrapper module such as birdeehub's.

Let me know if this is a better approach.
Best regards,
Arnaud
