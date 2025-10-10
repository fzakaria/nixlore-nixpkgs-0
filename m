From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud32: init at 32.0.0
Date: Fri, 10 Oct 2025 21:06:06 +0000
Message-ID: <446632.c3392308458@nixpkgs.nixlore.dev>
In-Reply-To: <446632@nixpkgs.nixlore.dev>
References: <446632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446632#issuecomment-3392308458
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How come `gpoddersync` got lost in this PR?

```
❯ : git diff
diff --git a/nixos/nextcloud.nix b/nixos//nextcloud.nix
index 9d84e17..4cabda4 100644
--- a/nixos/nextcloud.nix
+++ b/nixos/nextcloud.nix
@@ -11,7 +11,7 @@
       {
         services.nextcloud = {
           enable = true;
-          package = pkgs.nextcloud31;
+          package = pkgs.nextcloud32;
           hostName = "nextcloud.${homelabFqdn}";
         };
       }

❯ : nom build .#nixosConfigurations.host.config.system.build.toplevel
warning: Git tree '/home/x10an14/Documents/nix-conf' is dirty
error:
       … while calling the 'head' builtin
         at /nix/store/nbbcr40rk108j1pckbn3g09php4j1r32-source/lib/attrsets.nix:1701:13:
         1700|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1701|             head values
             |             ^
         1702|           else

       … while evaluating the attribute 'value'
         at /nix/store/nbbcr40rk108j1pckbn3g09php4j1r32-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/nbbcr40rk108j1pckbn3g09php4j1r32-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `systemd.services.nginx.serviceConfig':

       … while evaluating definitions from `/nix/store/nbbcr40rk108j1pckbn3g09php4j1r32-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.nginx.preStart':

       … while evaluating definitions from `/nix/store/nbbcr40rk108j1pckbn3g09php4j1r32-source/nixos/modules/services/web-servers/nginx/default.nix':

       … while evaluating the option `services.nginx.virtualHosts."nextcloud.homelab.x10an14.xyz".root':

       … while evaluating the option `services.nextcloud.extraApps':

       … while evaluating definitions from `/nix/store/fcnbk6lvhzmvf8yfj27fnaqqfrl91isw-source/modules/nextcloud/config.nix, via option flake.modules.nixos.base':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'gpoddersync' missing
       at /nix/store/fcnbk6lvhzmvf8yfj27fnaqqfrl91isw-source/modules/nextcloud/config.nix:36:15:
           35|               files_automatedtagging # https://apps.nextcloud.com/apps/files_automatedtagging (automate tagging of files according to criteria)
           36|               gpoddersync # https://apps.nextcloud.com/apps/gpoddersync (sync antennapod)
             |               ^
           37|               integration_paperless # https://apps.nextcloud.com/apps/integration_paperless (upload files to paperless)
┏━ 1 Errors:
 ⋮
┃        error: attribute 'gpoddersync' missing
┃        at /nix/store/fcnbk6lvhzmvf8yfj27fnaqqfrl91isw-source/modules/nextcloud/config.nix:36:15:
┃            35|               files_automatedtagging # https://apps.nextcloud.com/apps/files_automatedtagging (automate tagging of files according to criteria)
┃            36|               gpoddersync # https://apps.nextcloud.com/apps/gpoddersync (sync antennapod)
┃              |               ^
┃            37|               integration_paperless # https://apps.nextcloud.com/apps/integration_paperless (upload files to paperless)
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 23:03:48 after 3s
```

Ref
```nix
{ config, ... }: {
  # Nix installed apps
  services.nextcloud = {
    extraAppsEnable = true;
    extraApps = {
      # TODO: stalwart email
      inherit (config.services.nextcloud.package.packages.apps)
        calendar # https://apps.nextcloud.com/apps/calendar
        contacts # https://apps.nextcloud.com/apps/contacts
        dav_push # https://apps.nextcloud.com/apps/dav_push (calendar events pushing)
        files_automatedtagging # https://apps.nextcloud.com/apps/files_automatedtagging (automate tagging of files according to criteria)
        gpoddersync # https://apps.nextcloud.com/apps/gpoddersync (sync antennapod)
        integration_paperless # https://apps.nextcloud.com/apps/integration_paperless (upload files to paperless)
        news # https://apps.nextcloud.com/apps/news (rss feed(s) reader)
        notify_push # https://apps.nextcloud.com/apps/notify_push (push notifications w/default nextcloud files app)
        phonetrack # https://apps.nextcloud.com/apps/phonetrack (gps tracking & logging)
        richdocuments # https://apps.nextcloud.com/apps/richdocuments (google docs replacement)
        ;
    };
  };
}
```
