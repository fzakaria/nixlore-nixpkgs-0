From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Mon, 25 Aug 2025 21:20:26 +0000
Message-ID: <436857.rc2299167425@nixpkgs.nixlore.dev>
In-Reply-To: <436857.patch.e3ab7f3fa034@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev> <436857.patch.e3ab7f3fa034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#discussion_r2299167425
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -182,7 +182,7 @@ let
>      options = {
>        # see other options above
>        BIND = lib.mkOption {
> -        default = "/run/anubis/${instanceName name}.sock";
> +        default = "/run/anubis/${instanceName name}/${instanceName name}.sock";

using `${instanceName name}` here with `name = "myname";` would create the file path `/run/anubis/anubis-myname/anubis-myname.sock`, due to how the `instanceName` function works:
https://github.com/NixOS/nixpkgs/blob/13815f7e2ad8cb2fe187941d7609f307a611b5c9/nixos/modules/services/networking/anubis.nix#L13

This doesn't entirely appear intentional going by the release notes you've added, (`/run/anubis/‹name›/anubis-‹name›.sock`) you'd have to edit the `instanceName` function in order for this to work how you'd want it.

I'd then suggest the following for instanceName (and the other usage of it):
```diff
diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
index d44619446b7c..88f474f32b93 100644
--- a/nixos/modules/services/networking/anubis.nix
+++ b/nixos/modules/services/networking/anubis.nix
@@ -10,7 +10,7 @@ let

   cfg = config.services.anubis;
   enabledInstances = lib.filterAttrs (_: conf: conf.enable) cfg.instances;
-  instanceName = name: if name == "" then "anubis" else "anubis-${name}";
+  instanceName = name: if name == "" then "default" else name;

   commonSubmodule =
     isDefault:
@@ -258,7 +258,7 @@ in

     systemd.services = lib.mapAttrs' (
       name: instance:
-      lib.nameValuePair "${instanceName name}" {
+      lib.nameValuePair "anubis-${instanceName name}" {
         description = "Anubis (${if name == "" then "default" else name} instance)";
         wantedBy = [ "multi-user.target" ];
         after = [ "network-online.target" ];

```


And then you'd want to edit this line to be the following if you want the behavior you're describing:
```suggestion
        default = "/run/anubis/${instanceName name}/anubis-${instanceName name}.sock";
```

But feel free to edit as desired.
