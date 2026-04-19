From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/influxdb: rename default config section: cluster -> coordinator; nixos/tests/influxdb: add timeouts to ensure quick fail
Date: Sun, 19 Apr 2026 15:31:58 +0000
Message-ID: <481350.rc3107060357@nixpkgs.nixlore.dev>
In-Reply-To: <481350.rc3107055236@nixpkgs.nixlore.dev>
References: <481350@nixpkgs.nixlore.dev> <481350.rc3107055236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481350#discussion_r3107060357
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
> @@ -157,6 +156,13 @@ in
>  
>    config = lib.mkIf config.services.influxdb.enable {
>  
> +    assertions = [

Yeah, but i don't think it's easy or worth it to do it another way:

> Added an assertion because influxdb won't start if both sections are present. An automatic rename with a warning would be nicer but i think that isn't easily done with a freeform settings option and it probably won't affect that many users (if any) so it's probably acceptable to do it this way.
