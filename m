From: "Smephite" <Smephite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: fix service not starting due to missing nameservers
Date: Sun, 11 Jan 2026 16:02:53 +0000
Message-ID: <477843.c3734892207@nixpkgs.nixlore.dev>
In-Reply-To: <477843@nixpkgs.nixlore.dev>
References: <477843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477843#issuecomment-3734892207
X-GitHub-Login: Smephite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR!

I am not quite convinced that overwriting the DNS configuration is a sane default configuration.
There also seems to be confusion about this in the original headscale PR
https://github.com/juanfont/headscale/pull/2438/files#r2046953908

Tailscale also disables this overwrite by default (https://tailscale.com/kb/1054/dns#override-dns-servers), so it seems sensible to set the default value to false.

I feel that for a baseline configuration, this value is expected to be `false`, and only when thinking more about the network (as you mentioned), this value is a cog to turn.
