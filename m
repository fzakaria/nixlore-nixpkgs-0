From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird: init combined server module
Date: Wed, 26 Aug 2026 13:57:47 +0000
Message-ID: <556734.rc3863459177@nixpkgs.nixlore.dev>
In-Reply-To: <556734.patch.0c8ea5d48995@nixpkgs.nixlore.dev>
References: <556734@nixpkgs.nixlore.dev> <556734.patch.0c8ea5d48995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556734#discussion_r3863459177
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/combined.nix b/nixos/modules/services/networking/netbird/combined.nix
> @@ -0,0 +1,211 @@
> [...]
> +
> +    environmentFiles = lib.mkOption {
> +      type = lib.types.listOf lib.types.path;
> +      description = "Environment files";
> +      default = [ ];
> +    };
> +
> +    openSTUNPorts = lib.mkEnableOption "Open firewall ports for STUN";

There are multiple Ports that netbird uses, depending on each service:

management: tcp/443 (maybe 80 for a certificate, not sure?)
signal: tcp/443
p2p (stun): udp/80,443,3478,5555
relay: tcp/443 and udp/443

Therefore I think there should be separate options for those. Maybe a separate submodule per feature, so it's extendable in the future. Although I'm not 100% sure how we would layer this with the freeform settings (which option takes precedence):

```diff
- openSTUNPorts = lib.mkEnableOption "Open firewall ports for STUN";
+ stun = lib.types.submodule {
+    options = {
+      openFirewall = lib.mkEnableOption "Open firewall ports for STUN";
+    };
+ };
+
+ management = lib.types.submodule {
+   options = {
+     openFirewall = lib.mkEnableOption "Open firewall ports for STUN";
+   };
+ };
+
+ # ... other services
````
