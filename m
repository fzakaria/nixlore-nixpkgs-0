From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: add option to include database CLI tools in PATH
Date: Wed, 21 Jan 2026 19:29:41 +0000
Message-ID: <480768.c3780769652@nixpkgs.nixlore.dev>
In-Reply-To: <480768@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768#issuecomment-3780769652
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved the `kea-admin` tools to a separate output that is conditionally included in the NixOS module.

The Python libraries in Kea are not really intended for general consumption, they just exist to support `kea-shell`. I removed the separate output. Without this change, `kea-shell` does not work because it can't find the modules.

Finally, I've added a test that does DHCPv6 with a PostgreSQL database. The test adds an IP reservation through the control socket, to make sure we test API interactions as well.
