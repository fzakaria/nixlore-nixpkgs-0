From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 13:38:46 +0000
Message-ID: <545814.rc3740771039@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3740252742@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3740252742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740771039
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.md b/nixos/modules/services/networking/freenet-core.md
> @@ -0,0 +1,32 @@
> [...]
> +}
> +```
> +
> +This starts a Freenet node, opens its peer-to-peer UDP port, and makes the web
> +interface available at <http://127.0.0.1:7509/>.
> +
> +Nodes connect through existing gateways by default. To operate a publicly
> +reachable gateway instead, enable

Opening the host firewall is not sufficient in every network topology, so I expanded the module documentation in adfb4cc7a907. It now explains that normal peers attempt UDP hole punching, that symmetric NAT or CGNAT can still prevent direct inbound connectivity, and that gateways must have a publicly reachable address/port with any upstream router or provider firewall forwarding UDP traffic. I did not describe NAT as universally fatal because the normal-peer protocol is explicitly designed to hole-punch where the mapping behavior permits it.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
