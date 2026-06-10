From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Wed, 10 Jun 2026 13:29:35 +0000
Message-ID: <530006.rc3388694148@nixpkgs.nixlore.dev>
In-Reply-To: <530006.rc3386580356@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev> <530006.rc3386580356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#discussion_r3388694148
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/fingerprint/default.nix b/nixos/modules/hardware/facter/fingerprint/default.nix
> @@ -31,7 +31,11 @@ in
> [...]
> -  config.services.fprintd.enable = lib.mkIf config.hardware.facter.detected.fingerprint.enable (
> -    lib.mkDefault true
> -  );
> +  config = lib.mkIf config.hardware.facter.detected.fingerprint.enable {
> +    services.fprintd.enable = lib.mkDefault true;
> +
> +    hardware.facter.changes = {
> +      "services.fprintd.enable".fingerprint = true;

I understand your concern.

With the current implementation, if there is drift between the option actually configured by Facter and the entry registered in `hardware.facter.changes`, the user would probably only notice it indirectly: either by seeing an unexpected configuration result, or by inspecting the source code.

So I agree that relying on users to notice and report this kind of bug is not ideal.

Maybe a better approach would be to avoid declaring the NixOS option and the reporting entry separately. We could introduce a small helper function so both are declared from the same source of truth, for example:

```nix
moduleName="bluetooth";
mkFacterAssignment = moduleName: path: value:
  lib.mkMerge [
    (lib.setAttrByPath (lib.splitString "." path) value)

    {
      hardware.facter.changes.${path}.${moduleName} = value;
    }
  ];
```

Then the module could use it like this:

```nix
  config = lib.mkIf config.hardware.facter.detected.bluetooth.enable (
    mkFacterAssignment moduleName "hardware.bluetooth.enable" (lib.mkDefault true) 
  );
```

I'll give this approach a try.


This would make it much harder to update one side and forget the other one, since both the actual NixOS assignment and the reporting metadata would be generated from the same `path`.

It would not replace proper validation or tests, but I think it would reduce the risk of drift quite a bit.
