From: "jgopel" <jgopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: fix update script writing wrong zipHash
Date: Fri, 16 Oct 2026 15:04:50 +0000
Message-ID: <572162.c6218378728@nixpkgs.nixlore.dev>
In-Reply-To: <572162@nixpkgs.nixlore.dev>
References: <572162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572162#issuecomment-6218378728
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay here, I had to fall down the rabbit hole a bit. I think I have a design here though.

Here's my proposal: Just to state priors - I don't think it's good to mix generated and hand-written code together, so I set out to avoid that. To separate the generated `zipHash` from the rest of the `default.nix`, I propose adding an adjacent file. I think TOML probably makes the most sense since it can handle comments, and we probably want a comment noting that this is generated. `default.nix` then loads `version` and `zipHash` via `importTOML`. `update_grafana_plugins.sh` can generate and replace `sources.toml` (or whatever), rather than having to do in-place modification of `default.nix`.

If you're happy with this design, I can put together an initial implementation of this for us to discuss specifics on.
