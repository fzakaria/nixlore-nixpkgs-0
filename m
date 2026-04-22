From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Wed, 22 Apr 2026 14:43:40 +0000
Message-ID: <499230.rc3124785482@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3122358927@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3122358927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3124785482
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pdudaemon.nix b/nixos/modules/services/hardware/pdudaemon.nix
> @@ -0,0 +1,144 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
> +
> +    systemd.services.pdudaemon = {
> +      after = [ "network-online.target" ];

Thanks for your concern.

> Especially since this service might be needed to resolve any network not beeing properly online problems?

I think its important not to mix the _devices under test_ (DUT) with the helpers for the `test harness` (in this case pdudaemon) here.
While your assessment is right that one could use pdudaemon to verify network problems in the DUT, this does not imply it would be okay to run pdudaemon in an environment with unreliable network access.

> But the important question is IMHO more so whether pdudaemon can handle the network not beeing online and less about it's usefulness in that situation.

I think this is getting a little too far, but sure.
In its current version pdudaemon implements an asynchronous queue of (network-)requests against all sorts of APIs of PDUs.
A configured PDU not being available silently stalls the whole service, while it waits for each request to timeout one after another.

There is no reporting to the user of the pdudaemon API that something went wrong and with a series of retries you can easily render the whole API useless until a restart.

In my professional opinion: this software was not designed to handle network outages yet and I think network-online is the right choice for the time being.
Once the software matures I'll gladly reduce the systemd-target to the passive one.
