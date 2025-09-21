From: "youmu-ze-goast3" <youmu-ze-goast3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/rutorrent: rutorrent rpc freezes
Date: Sun, 21 Sep 2025 09:53:09 +0000
Message-ID: <444923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444923
X-GitHub-Login: youmu-ze-goast3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I use this module like described at https://github.com/NixOS/nixpkgs/pull/216713 here:

#a> I've tried this branch. What's a minimal configuration for making the webui work?
>
> ```nix
> services.rutorrent.enable = true;
> services.rtorrent.enable = true;
> ```
>
> Don't seem to cut it, no http server seems to be listening
```nix

{pkgs,...}: {
  services.rtorrent = {
    openFirewall = true;
    enable = true;
    port = 5000;
    # TODO my pkgs.rtorrent crashes due to bad addresses/pointers being used trough/because of/from/... libcrypto or sth dunno there is an issue on github
    # (maybe this is fixed already)
     package = pkgs.jesec-rtorrent;
  };
  
  services = {
    nginx = {
      enable = true;
      virtualHosts."127.0.0.1" = {
        enableACME = false;
        addSSL = false;
      };
    };
    rutorrent = {
      enable = true;
      hostName = "127.0.0.1";
      nginx = {
        enable =  true;
      };
      # they shouldn't be required with the default config but its pretty neat stuff that comes for free
      # basically as its part of the repo already
      plugins = [
        "httprpc"
        "data" # adds an http download optoion to the files tab 
        "diskspace"  #well shows diskspace
        "edit" # allows you to edit trackers of a torrent
        "erasedata"  # allows deleting a torrent AND erasing data
        "theme" #allows custom themes
        "trafic" #traffic stats (yes its spelled like this)
        "seedingtime" #see 
        "create"  #make torrents
        "rss" #can use feeds
        "throttle" #set speed limitations for torrents
        #"cookies" #if sb needs to auth to tracker with cookies
        #"retrackers" automatically adds our trackers tofiles
        "scheduler" #allows to set speed/ul/dl limitations based on daytime/time frames
        #"autotools" #do shit on lets say completed dl
        "datadir" #so you can change it
        "geoip" #so you can see nice lil country flags
        "tracklabels" # make a label for eachtracker
        "ratio" #ratio limits
        #"unpack" # so you can unrar/unzip downloaded shit
        "extsearch" # internal search function to many public/private trackers
        #"loginmgr" # for sites when cookies fail to use rss/pluginextsearch
        #"rssurlrewrite" # rewrite http links for rss feeds with regular expressions
        #"feeds"
        "mediainfo"
        #"history"
        "screenshots"
        "spectrogram" #show the spectogram of torrent files
        "_task" # dependency for some of the plugins
        "uploadeta" #shows ETA
        "bulk_magnet" #pulk operations with magnets
  
        "check_port" #check if were connectable
        "filedrop" #drop files into it (multiple)
        "source" #download torrent file from ui back to client
        "_getdir" #comfortable host fs navitator bar
      ];
    };
  };
}
```
seems to work for me

![image](https://github.com/NixOS/nixpkgs/assets/125610892/92b4266c-fa2e-464b-94ef-479849ffd51d)

_Originally posted by @bolives-hax in https://github.com/NixOS/nixpkgs/issues/216713#issuecomment-1939779514_

. It sort of work but every once in a while rutorrent become unresponsive. This can be during loading screen :

https://github.com/user-attachments/assets/6323118a-cd66-4101-ad7a-3adf4422fadc

upon accessing the nginx OR it can be when it was already loaded succesfully and working for a while but then saying request time out in webui:

https://github.com/user-attachments/assets/0a44a8dc-2e4e-4a61-b249-4f25fa300119

until it work again 90 second later.

When I check logs of nginx i see sth like this
```
Sep 12 03:41:33 nixos nginx[PID]: 2025/09/12 03:41:33 [error] ...#....: *.... upstream timed out (110: Connection timed out) while reading response header from upstream, client: $MY_IP, $MORE_DOX, upstream: fastcgi://unix:/run/phpfpm/rutorrent.sock
```
in `systemctl status nginx.service`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444923
