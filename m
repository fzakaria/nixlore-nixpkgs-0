From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Sat, 25 Apr 2026 21:16:53 +0000
Message-ID: <489889.c4320575345@nixpkgs.nixlore.dev>
In-Reply-To: <489889@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#issuecomment-4320575345
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> double nixpkgs module evaluation?

Basically the definitions (user stuff) going into `nixpkgs.config` would be processed by the module twice.
Once going from `config.nixpkgs.config` in the modules to `options.nixpkgs.config.value`, and then again inside the Nixpkgs entrypoint.
@hsjobeki's solution sidesteps that nicely using `apply`.
