From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Tue, 11 Aug 2026 22:32:18 +0000
Message-ID: <461073.rc3762210873@nixpkgs.nixlore.dev>
In-Reply-To: <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3762210873
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/udp514-journal.nix b/nixos/modules/services/logging/udp514-journal.nix
> @@ -0,0 +1,70 @@
> [...]
> +  description = "Forward syslog from network (udp/514) to journal";
> +in
> +{
> +  options = {
> +    services.udp514-journal = {
> +      enable = lib.mkEnableOption "udp514-journal systemd socket/service";
> +
> +      openFirewall = lib.mkEnableOption "Open firewall port";

`mkEnableOption` renders its description as `Whether to enable ${x}.`, maybe we should rethink these ones?

```suggestion
      enable = lib.mkEnableOption "the udp514-journal systemd socket/service";

      openFirewall = lib.mkEnableOption "" // {
        description = "Wether to open the port in the firewall.";
      };
```
