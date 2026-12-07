From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman-tui: Podman cannot find any default service to connect
Date: Mon, 07 Dec 2026 07:06:53 +0000
Message-ID: <598595.c7474612009@nixpkgs.nixlore.dev>
In-Reply-To: <598595@nixpkgs.nixlore.dev>
References: <598595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598595#issuecomment-7474612009
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by an upstream podman-tui 2.0.0 change:

- containers/podman-tui#766 removed the fallback that synthesized a default `localhost` connection when no connection was configured.
- v2 only reads connections from the podman configuration (`podman-connections.json` and `containers.conf` service destinations). With none configured, the connection list is empty: `SYSTEM CONNECTIONS[0]`.
