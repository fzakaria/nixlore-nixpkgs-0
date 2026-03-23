From: "takac" <takac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Mon, 23 Mar 2026 23:23:23 +0000
Message-ID: <501463.r3995359446@nixpkgs.nixlore.dev>
In-Reply-To: <501463@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#pullrequestreview-3995359446
X-GitHub-Login: takac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `preStart` always overwrites the config with the Nix-generated one (`install -m 600 ${configFile} ${configPath}`) before running the Python script, so the script only ever sees clean INI output from `lib.generators.toINI` — not qBittorrent's runtime config. Config size/complexity from qBittorrent's own writes is irrelevant here.

I've addressed the other feedback:
- Use `configPath` instead of hardcoded path in tmpfiles
- Validate empty password files in the Python script
- Moved `passwordFile` to a specialisation on `simple` (no separate VM)
- Test now removes any existing config before switching to the passwordFile specialisation, ensuring the "no prior config" path is exercised
