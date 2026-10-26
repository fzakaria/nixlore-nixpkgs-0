From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 11:47:35 +0000
Message-ID: <566901.c6415242694@nixpkgs.nixlore.dev>
In-Reply-To: <566901@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#issuecomment-6415242694
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now introduced 2 new options for the DNS firewall problem:
- `virtualisation.podman.dns.openFirewall`: Allows DNS traffic for all interfaces configured in the option below.
- `virtualisation.podman.dns.interfaces`: Includes the default podman network interface and the podman wildcard by default, allows users to easily add their own custom interfaces.

I think having an explicit API for this is better than having firewall snippets in the release notes, this way once we have traffic marking in netavark we can prevent snippets rotting in configs forever.

I also added podman tests for all 3 NixOS firewall backends to test this behavior across firewall backends
