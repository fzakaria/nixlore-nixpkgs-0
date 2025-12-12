From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Fri, 12 Dec 2025 13:56:06 +0000
Message-ID: <466747.c3646584051@nixpkgs.nixlore.dev>
In-Reply-To: <466747@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#issuecomment-3646584051
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I understand now. The config file is symlinked to the config in the nix store, causing problems when the application tries to write to it. Not ideal behavior indeed.

Couple options from the top of my head:
- Sometimes services copy the file from the nix store to the config dir during service startup. Like so: https://github.com/NixOS/nixpkgs/blob/b00b0e5d230b246bf6aa130ee4ad5e6072c3637c/nixos/modules/services/torrent/cross-seed.nix#L210 That way the file is writable for the application, but is reset on every service start.
- Another pattern visible in the cross-seed module it to let the application first generate the config, and then merge it with the custom config: https://github.com/NixOS/nixpkgs/blob/acb374227d9a4cd0c3eb8406a4f04eeeb4cf1a50/nixos/modules/services/torrent/cross-seed.nix#L18

You're probably the best judge if these are options worth exploring.

The package builds fine and seems to run okay. Nice!
