From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Tue, 17 Feb 2026 10:36:05 +0000
Message-ID: <485285.r3813117449@nixpkgs.nixlore.dev>
In-Reply-To: <485285@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#pullrequestreview-3813117449
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can't just print, you need to return a list of dict for the python node. Here's a code that'll work for both js and python that you can put in your code node: return [{1:1}]

Thanks that works! (I also blindly deleted the default sample code which would've been sufficient for testing :facepalm: ).

> @gepbird Reflecting on readOnly and internal after you suggest them, I saw that N8N_USER_FOLDER is a readOnly option. It seems odd to me. Do we not want to allow someone to change the state directory if they want?

This was suggested in https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2406879765 by @dotlambda.
Personally I always use the `/var/lib/<module>` directory for storing data, but I can imagine that someone wants to store it in another place (in that case they may just mount a partition to the whole `/var/lib`). Most modules don't expose this option, and users have to set `systemd.services.n8n.serviceConfig.StateDirectory = lib.mkForce "/path/to/module/dir"`.
If we remove `readOnly`, it should be linked with the `StateDirectory`.
We shouldn't mark it as `internal`, because users may want to use it in other services like backups, and it's a little nicer than writing out the whole `config.systemd.services.n8n.serviceConfig.StateDirectory`.

Nit: this PR has a little more changes than just adding runners (e.g. maintainer addition, custom extensions refactor), can you split them into individual commits?
