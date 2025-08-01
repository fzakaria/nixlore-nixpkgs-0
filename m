From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/glance.configFile AND/OR glance.extraConfig
Date: Fri, 01 Aug 2025 02:10:15 +0000
Message-ID: <426790.c3141922660@nixpkgs.nixlore.dev>
In-Reply-To: <426790@nixpkgs.nixlore.dev>
References: <426790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426790#issuecomment-3141922660
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adapting every single config option that gets added each release for software with a highly dynamic and changing configuration set like glance

[RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) is precisely about not doing that, and it’s one of the most widely‐adopted RFCs in Nixpkgs. `settings` should support any configuration option generically, including new ones that get added, without them having to be declared.

You can use arbitrary YAML already in any RFC 42 option if you are okay with *import‐from‐derivation*:

```nix
{ lib, pkgs, ... }:

{
  services.glance.settings = lib.importJSON (
    pkgs.runCommand "settings.json" {
      nativeBuildInputs = [ pkgs.remarshal_0_17 ];
    } ''yaml2json ${./settings.yaml} "$out"''
  );
}
```

Or, in this case, since Glance supports include directives, it should be as simple as:

```nix
{
  services.glance.settings."$include" = "${./settings.yaml}";
}
```

So there does not seem to be any benefit to adding more complexity here.
