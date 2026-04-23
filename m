From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Thu, 23 Apr 2026 17:17:32 +0000
Message-ID: <511825.rc3132515996@nixpkgs.nixlore.dev>
In-Reply-To: <511825.rc3115497439@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev> <511825.rc3115497439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#discussion_r3132515996
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-multiplexers/tmux-plugins/tmux-fingers/default.nix b/pkgs/applications/terminal-multiplexers/tmux-plugins/tmux-fingers/default.nix

I don't think necessarily the plugins have to go into `pkgs/applications/terminal-multiplexers/zellij-plugins`. For example [nushell moved its plugins to by-name](https://github.com/NixOS/nixpkgs/commit/2c0617ed829b799c7e1b49b1e3c01ddba16d3db9). They flattened the namespace (`nushellPlugins.<name>` -> `nushell-plugin-<name>`). They had to add aliases (producing confusing r-ryantm PR titles in the process), but this PR is a great opportunity to move to `by-name` right away since we don't have to add aliases at this point. Especially since zellij itself is also already in by-name.
