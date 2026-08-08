From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 07:27:19 +0000
Message-ID: <545814.rc3740252742@nixpkgs.nixlore.dev>
In-Reply-To: <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740252742
X-GitHub-Login: xyven1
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

Is this really sufficient to run this? Wont most NATs essentially make hole-punching impossible (randomized outbound, default block all incoming), not to mention the proliferation of CGNAT? Maybe a comment here about ensuring the upstream network is configured would be helpful here (I guess I am assuming UPnP is dead at this point, which I hope it is, but maybe that is not generally the case).
