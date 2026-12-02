From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 02 Dec 2026 01:40:50 +0000
Message-ID: <587981.rc4763564567@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4763564567
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202014050.t6EA4r1gfTt5CyaABIb90DZ5-eLvIXRSqtZYJMsAe44@z>

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  doCheck = true;
> +  doInstallCheck = true;
> +
> +  checkFlags = [
> +    # Requires a routable outgoing IPv4 address
> +    "--skip=network::udp::udp_clients::tests::each_flow_keeps_the_outgoing_address_that_was_current_when_it_opened"
> +    "--skip=nethernet_with_signaling_"

Multiple tests were failing:
```
       > failures:
       >     nethernet_with_signaling_ipv6_clients_reach_the_outgoing_ipv4_address
       >     nethernet_with_signaling_keeps_the_port_offset_at_the_outgoing_address
       >     nethernet_with_signaling_logs_each_outage_once
       >     nethernet_with_signaling_loopback_udp_reaches_the_outgoing_address_and_replies_return
       >     nethernet_with_signaling_non_loopback_target_is_used_as_configured
       >     nethernet_with_signaling_without_outgoing_ipv4_drops_and_counts_until_a_packet_finds_one
```
