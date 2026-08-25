From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.ha_mcp_tools: Install Python module via Nix instead of UV
Date: Tue, 25 Aug 2026 04:19:36 +0000
Message-ID: <556183.c5405096846@nixpkgs.nixlore.dev>
In-Reply-To: <556183@nixpkgs.nixlore.dev>
References: <556183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556183#issuecomment-5405096846
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some investigation and the UV path only runs for the in-process server entry introduced in 7.10. Older entries are treated as the tools entry, which explains why my setup kept working.

I've opened https://github.com/homeassistant-ai/ha-mcp/issues/2272 to add support for externally managed packages through [`skip_pip`](https://developers.home-assistant.io/docs/dev_101_config/). If that lands, nixpkgs should only need to add `ha-mcp` as a dependency and pass `--skip-pip`.
