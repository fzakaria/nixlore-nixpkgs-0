From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nzbget: configuration not respected
Date: Wed, 10 Dec 2025 11:31:46 +0000
Message-ID: <465880.c3636647914@nixpkgs.nixlore.dev>
In-Reply-To: <465880@nixpkgs.nixlore.dev>
References: <465880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465880#issuecomment-3636647914
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I saw this comment. But it conflicts with `services.nzbget.settings`. I have now written my configuration in the conf file, and that works. I prefer reproducibility, so I specify the options in the NixOS config whenever possible. Unfortunately, this is handled differently in different packages. For example, PiHole blocks configuration via the GUI via nix (you can change this if you know how), and in Immich you can choose one of the two methods. This needs to be commented accordingly, not just as a comment in a .nix file.

Here are my nix conf:
```nix
services.nzbget = {
        enable = true;
        settings = {
          MainDir = "/mnt/downloads";
          DestDir = "/mnt/downloads";
          InterDir = "";
          NzbDir = "/mnt/nzb/nzb";
          QueueDir = "${stateDir}/queue";
          ScriptDir = "${stateDir}/scripts";
          LockFile = "${stateDir}/nzbget.lock";
          LogFile = "${stateDir}/nzbget.log";
          "Server1.Name" = "news.top;
          "Server1.Host" = "news.news.top";
          ControlPort = 6789;
          ControlPassword = "";
          DaemonUsername = "${config.services.nzbget.user}";
          UMask = "";
          "Category1.Name" = "Film konvertieren";
          "Category1.Extensions" = "Logger, pfftn_3x, ExtendedUnrar, convertingMovie, EMail";
          "Category2.Name" = "Radarr";
          "Category2.Extensions" = "pfftn_3x, ExtendedUnrar, convertingMovie, EMail";
          "Category3.Name" = "Sonarr";
          "Category3.Extensions" = "pfftn_3x, ExtendedUnrar, convertingMovie, EMail";
          AppendCategoryDir = false;
          NzbDirInterval = 0;
          DupeCheck = false;
          ArticleCache = 100;
          WriteBuffer = 1024;
          DetailTarget = lib.mkForce "none";
          DebugTarget = "none";
          DirectUnpack = true;
          UnrarCmd = "unrar x -ai";
          SevenZipCmd = "7zz";
          Extensions = "Logger, pfftn_3x, ExtendedUnrar, EMail, convertingMovie";
          ScriptOrder = "Logger, pfftn_3x, ExtendedUnrar, convertingMovie, EMail";
          "EMail:SendMail" = "OnFailure";
          "EMail:From" = "mail@host.com <mail@host.com>";
          "EMail:To" = "mail2@host.com";
          "EMail:Server" = "smtp.host2.com";
          "EMail:Port" = 465;
          "EMail:Encryption" = "force";
          "EMail:Username" = "user@host2.com";
          "EMail:Statistics" = true;
          "EMail:FileList" = false;
          "EMail:BrokenLog" = true;
          "EMail:NzbLog" = "OnFailure";
          "convertingMovie:PresetDir" = "/var/lib/nzbget/handbrake_presets";
          "convertingMovie:FileExtension" = "mkv";
          "convertingMovie:FileSize" = 15;
          "ExtendedUnrar:UnrarPath" = "";
          "ExtendedUnrar:WaitTime" = 2;
          "ExtendedUnrar:DeleteLeftover" = true;
        };
      };
```
And here are the sysmctl cat:
```
# /etc/systemd/system/nzbget.service -> /nix/store/79znij6zlb3xf3zlr526jphw6ka0i5zk-unit-nzbget.service/nzbget.service
[Unit]
After=network.target
Description=NZBGet Daemon

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/3bhbi8r5dx9xj6h6gz1zd62cd315z39y-glibc-locales-2.40-66/lib/locale/locale-archive"
Environment="PATH=/nix/store/anpavmzspvd1p2f9f7i7yfxr0v4cwaj5-7zz-25.01/bin:/nix/store/q1d3fraya25lg6cgcdrisnv35zpaph3j-unrar-7.2.2/bin:/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin:/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin:/nix/store/3c6r8gh8zrqw8xmncmlj9vivz9rz6r30-util-linux-2.41.2-bin/bin:/nix/store/5liyi8v7q5612wza113d3jbcihjgh5fc-handbrake-1.10.2/bin:/nix/store/3513dylm8fcbxc4z0dangl2fgrh0y1q2-mediainfo-25.09/bin:/nix/store/av4xw9f56xlx5pgv862wabfif6m1yc0a-findutils-4.10.0/bin:/nix/store/x3zjxxz8m4ki88axp0gn8q8m6bldybba-gnugrep-3.12/bin:/nix/store/82vqj9jg3k726w7lmc2sa4zxk9ls59ym-bc-1.08.2/bin:/nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin:/nix/store/anpavmzspvd1p2f9f7i7yfxr0v4cwaj5-7zz-25.01/sbin:/nix/store/q1d3fraya25lg6cgcdrisnv35zpaph3j-unrar-7.2.2/sbin:/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/sbin:/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/sbin:/nix/store/3c6r8gh8zrqw8xmncmlj9vivz9rz6r30-util-linux-2.41.2-bin/sbin:/nix/store/5liyi8v7q5612wza113d3jbcihjgh5fc-handbrake-1.10.2/sbin:/nix/store/3513dylm8fcbxc4z0dangl2fgrh0y1q2-mediainfo-25.09/sbin:/nix/store/av4xw9f56xlx5pgv862wabfif6m1yc0a-findutils-4.10.0/sbin:/nix/store/x3zjxxz8m4ki88axp0gn8q8m6bldybba-gnugrep-3.12/sbin:/nix/store/82vqj9jg3k726w7lmc2sa4zxk9ls59ym-bc-1.08.2/sbin:/nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/sbin"
Environment="TZDIR=/nix/store/xaa75rd44q62nc9mrbvym9d1m6gy0fj8-tzdata-2025b/share/zoneinfo"
ExecStart=/nix/store/0ws3nwb037l43lmsb4zcy6yjyvqsdmlw-nzbget-25.4/bin/nzbget --server --configfile /var/lib/nzbget/nzbget.conf -o AppendCategoryDir=no -o ArticleCache=100 -o Category1.Extensions='Logger, pfftn_3x, ExtendedUnrar, convertingMovie, EMail' -o Category1.Name='Film konvertieren' -o Category2.Extensions='pfftn_3x, ExtendedUnrar, convertingMovie, EMail' -o Category2.Name=Radarr -o Category3.Extensions='pfftn_3x, ExtendedUnrar, convertingMovie, EMail' -o Category3.Name=Sonarr -o ConfigTemplate=/nix/store/0ws3nwb037l43lmsb4zcy6yjyvqsdmlw-nzbget-25.4/share/nzbget/nzbget.conf -o ControlPassword='' -o ControlPort=6789 -o DaemonUsername=nzbget -o DebugTarget=none -o DestDir=/mnt/downloads -o DetailTarget=none -o DirectUnpack=yes -o DupeCheck=no -o EMail:BrokenLog=yes -o EMail:Encryption=force -o EMail:FileList=no -o EMail:From='mail@host.com <mail@host.com>' -o EMail:NzbLog=OnFailure -o EMail:Port=465 -o EMail:SendMail=OnFailure -o EMail:Server=smtp.host2.com -o EMail:Statistics=yes -o EMail:To=mail2@host.com -o EMail:Username=user@host2.com -o ErrorTarget=screen -o ExtendedUnrar:DeleteLeftover=yes -o ExtendedUnrar:UnrarPath='' -o ExtendedUnrar:WaitTime=2 -o Extensions='Logger, pfftn_3x, ExtendedUnrar, EMail, convertingMovie' -o InfoTarget=screen -o InterDir='' -o LockFile=/var/lib/nzbget/nzbget.lock -o LogFile=/var/lib/nzbget/nzbget.log -o MainDir=/mnt/downloads -o NzbDir=/mnt/nzb/nzb -o NzbDirInterval=0 -o OutputMode=loggable -o QueueDir=/var/lib/nzbget/queue -o ScriptDir=/var/lib/nzbget/scripts -o ScriptOrder='Logger, pfftn_3x, ExtendedUnrar, convertingMovie, EMail' -o Server1.Host=news.news.top -o Server1.Name=news.top -o SevenZipCmd=7zz -o UMask='' -o UnrarCmd='unrar x -ai' -o UpdateCheck=none -o WarningTarget=screen -o WebDir=/nix/store/0ws3nwb037l43lmsb4zcy6yjyvqsdmlw-nzbget-25.4/share/nzbget/webui -o WriteBuffer=1024 -o WriteLog=none -o convertingMovie:FileExtension=mkv -o convertingMovie:FileSize=15 -o convertingMovie:PresetDir=/var/lib/nzbget/handbrake_presets
ExecStartPre=/nix/store/gj3d7vv8kxzc2vnvbiyf8zwmw1bkwiy3-unit-script-nzbget-pre-start/bin/nzbget-pre-start
ExecStop=/nix/store/0ws3nwb037l43lmsb4zcy6yjyvqsdmlw-nzbget-25.4/bin/nzbget --quit
Group=nzbget
Restart=on-failure
StateDirectory=nzbget
StateDirectoryMode=0750
UMask=0002
User=nzbget

[Install]
WantedBy=multi-user.target
```
You also have an mapping function in place (https://github.com/NixOS/nixpkgs/blob/d9bc5c7dceb30d8d6fafa10aeb6aa8a48c218454/nixos/modules/services/misc/nzbget.nix#L14), you can enrich it, to map:
```nix
Server1 = {
  Name = "name";
  Host = "host";
};
```
to `"Server1.Name" = "name";`.
