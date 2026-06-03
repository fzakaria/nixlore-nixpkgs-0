From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.difftastic-nvim: init at 0.0.9
Date: Wed, 03 Jun 2026 01:30:13 +0000
Message-ID: <526605.c4608322337@nixpkgs.nixlore.dev>
In-Reply-To: <526605@nixpkgs.nixlore.dev>
References: <526605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526605#issuecomment-4608322337
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've personally been using this myself for about a week and have found no problems except for upstream problems in large diffs which can cause mlua problems, but otherwise this has been working fantastically.

the release_dir substitution is the most reliable way to have it accurately pull in the dylib and some other non-generated plugins use similar logic, linking it into a target/release dir is just a bit of a nightmare scenario as opposed to just replacing the release_dir to the actual drvs output

additionally the symlink is required as upstreams source code says that luajit needs a .so to load even on macos and the name cannot start with lib so this symlink facilitates that, it cannot be renamed either as upstream looks for the system ext and expects a symlink to it named "difftastic_nvim.so" on unix systems. 
a windows implementation would be a bit different and we will cross that bridge when nix on windows is more stable
