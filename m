From: "2Kaleb" <2Kaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/headscale: dns split & extra_records options
Date: Thu, 04 Dec 2025 13:42:25 +0000
Message-ID: <467811.c3612330266@nixpkgs.nixlore.dev>
In-Reply-To: <467811@nixpkgs.nixlore.dev>
References: <467811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467811#issuecomment-3612330266
X-GitHub-Login: 2Kaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps also add an option `services.headscale.settings.dns.override_local_dns`?

Recently, when updating system to 25.11., a failure in `headscale.service` prevented switching to the new generation due to error `dns.nameservers.global must be set when dns.override_local_dns is true`.

Currently, NixOS generates a `headscale.yaml` with defaults
```
dns:
   override_local_dns: true
   nameservers:
       global:
```
which throws the above error. In fact, `override_local_dns` is not set at all, but is true by [default](https://github.com/juanfont/headscale/blob/eb788cd007119472b99787c8c3af6d6204e8b834/config-example.yaml#L281).

So, to make it consistent with the default headscale configuration, perhaps `headscale.nix` should set 
   `services.headscale.settings.dns.nameservers.global = [ "1.1.1.1" "1.0.0.1" "2606:4700:4700::1111" "2606:4700:4700::1001" ];` or  `services.headscale.settings.dns.override_local_dns=false` by default? 
   Setting the global nameservers enabled switching to the new generation in my case.
