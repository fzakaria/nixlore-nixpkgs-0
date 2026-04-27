From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Mon, 27 Apr 2026 12:17:46 +0000
Message-ID: <511476.rc3147202571@nixpkgs.nixlore.dev>
In-Reply-To: <511476.rc3147039935@nixpkgs.nixlore.dev>
References: <511476@nixpkgs.nixlore.dev> <511476.rc3147039935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511476#discussion_r3147202571
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,61 @@
> [...]
> +    services.dbus.packages = [ cfg.package ];
> +
> +    systemd = {
> +      packages = [ cfg.package ];
> +      services.logid = {
> +        wantedBy = [ "graphical.target" ];
> +        serviceConfig.ExecStart = [
> +          ""

> > what is the empty string doing here? if it is to override the original ExecStart, wouldn't it make more sense to do `ExecStart = lib.mkForce [ "${lib.getExe cfg.package} -c ${configFile}" ];`?
> 
> I couldn't find this approach used in the nixpkgs repository. I’d be happy to make changes if you can point out where this pattern is applied.

ah, yes, in this case it makes more sense to do / must be done like this, mkForce would just clear it for other nixos modules but not from the package
