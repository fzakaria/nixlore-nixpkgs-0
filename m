From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Mon, 21 Jul 2025 04:17:56 +0000
Message-ID: <426875.rc2218151256@nixpkgs.nixlore.dev>
In-Reply-To: <426875.r3036398967@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.r3036398967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2218151256
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,924 @@
> [...]
> +            console_path = mkDefault consoleFile;
> +            profiles_path = mkDefault localProfilesFile;
> +
> +            online_client = mkDefault {
> +              sharing = mkDefault true;
> +              pull = mkDefault {
> +                community = mkDefault true;
> +                blocklists = mkDefault true;

```suggestion
            enable = lib.mkDefault false;
            listen_uri = lib.mkDefault "127.0.0.1:8080";

            console_path = lib.mkDefault consoleFile;
            profiles_path = lib.mkDefault localProfilesFile;

            online_client = lib.mkDefault {
              sharing = lib.mkDefault true;
              pull = lib.mkDefault {
                community = lib.mkDefault true;
                blocklists = lib.mkDefault true;
```
