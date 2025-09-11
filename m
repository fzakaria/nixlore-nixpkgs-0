From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victoriatraces: init at 0.2.0
Date: Thu, 11 Sep 2025 07:52:13 +0000
Message-ID: <441750.rc2339232956@nixpkgs.nixlore.dev>
In-Reply-To: <441750.rc2337472933@nixpkgs.nixlore.dev>
References: <441750@nixpkgs.nixlore.dev> <441750.rc2337472933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441750#discussion_r2339232956
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriatraces.nix b/nixos/modules/services/databases/victoriatraces.nix
> @@ -0,0 +1,173 @@
> [...]
> +    "-httpAuth.password=file://%d/basic_auth_password"
> +  ];
> +in
> +{
> +  options.services.victoriatraces = {
> +    enable = mkEnableOption "VictoriaTraces is an open source distributed traces storage and query engine from VictoriaMetrics";
> +    package = mkPackageOption pkgs "victoriatraces" { };
> +    listenAddress = mkOption {

While I definitely see your point, the current implementation (that matches the other Victoria* modules: [metrics](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/victoriametrics.nix#L47), [logs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/victorialogs.nix#L39)) serves the format of the underlying option:
```
-httpListenAddr array
       TCP address to listen for incoming http requests. See also -httpListenAddr.useProxyProtocol
       Supports an array of values separated by comma or specified via multiple flags.
       Value can contain comma inside single-quoted or double-quoted string, {}, [] and () braces.
```

This allows the user to set it as something like `localhost:1234,192.168.1.2:5678` to listen on multiple addresses on different ports, for example. Splitting this option up into a separate `port` option would hinder this flexibility and introduce complexity that I don't think is worth it.

However, I'm glad you raised the point, because I do think the `description` for the option could better reflect what's actually implemented underneath and should probably be changed in the other Victoria* modules too. Perhaps something like this?
```nix
listenAddress = mkOption {
  default = ":10428";
  type = types.str;
  example = "localhost:10428,192.168.1.100:10429";
  description = ''
    TCP address(es) to listen for incoming http requests.
    Supports a single address or multiple comma-separated addresses.
    Each address must be specified as "host:port" or ":port" to listen on all interfaces.
  '';
};
```

*P.S: I didn't know about `lib.types.port`, how fancy* 🎩
