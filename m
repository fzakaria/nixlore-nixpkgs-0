From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: Unable to access library directories outside CWD
Date: Mon, 27 Jul 2026 02:10:54 +0000
Message-ID: <546083.c5086600588@nixpkgs.nixlore.dev>
In-Reply-To: <546083@nixpkgs.nixlore.dev>
References: <546083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546083#issuecomment-5086600588
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, I modified the [existing navidrome module test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/navidrome.nix) to set a MusicFolder like so:
```nix
{ pkgs, ... }:
{
  name = "navidrome";

  nodes.machine =
    { ... }:
    {
      systemd.tmpfiles.settings.navidrome."/mnt/music".d = { };
      services.navidrome = {
        enable = true;
        plugins = with pkgs.navidromePlugins; [
          listenbrainz-daily-playlist
        ];
        settings.MusicFolder = "/mnt/music";
      };
    };

  testScript = ''
    machine.wait_for_unit("navidrome")
    machine.wait_for_console_text("Starting plugin manager")
    # Make sure we saw at least one plugin load
    machine.wait_for_console_text("plugin=listenbrainz-daily-playlist")
    machine.wait_for_open_port(4533)
  '';
}
```
Logs
```
machine # [    7.343141] navidrome[683]:  _   _             _     _
machine # [    7.343616] navidrome[683]: | \ | |           (_)   | |
machine # [    7.344052] navidrome[683]: |  \| | __ ___   ___  __| |_ __ ___  _ __ ___   ___
machine # [    7.344566] navidrome[683]: | . ` |/ _` \ \ / / |/ _` | '__/ _ \| '_ ` _ \ / _ \
machine # [    7.345136] navidrome[683]: | |\  | (_| |\ V /| | (_| | | | (_) | | | | | |  __/
machine # [    7.345705] navidrome[683]: \_| \_/\__,_| \_/ |_|\__,_|_|  \___/|_| |_| |_|\___|
machine # [    7.346273] navidrome[683]:                            Version: 0.63.2 (v0.63.2)
machine # [    7.350875] navidrome[683]: time="2026-07-27T02:07:03Z" level=info msg="Loaded configuration" file=/nix/store/p3vwbcllj92hbfsnig22j3sbxy1s9394-navidrome.json
machine # [    7.450594] navidrome[683]: time="2026-07-27T02:07:03Z" level=info msg="Creating DB Schema"
machine # [    7.903319] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Starting signaler"
machine # [    7.905334] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Periodic scan is DISABLED"
machine # [    7.909056] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Running initial setup"
machine # [    7.909956] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Setting Session Timeout" value=48h
machine # [    7.910762] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Creating new JWT secret, used for encrypting UI sessions"
machine # [    7.912424] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Login rate limit set" requestLimit=5 windowLength=2
machine # [    7.914032] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Found ffmpeg" path=/nix/store/8a1pp3k9dy1lk8841b50mg0rcfcikcjx-ffmpeg-headless-8.1.2-bin/bin/ffmpeg
machine # [    7.915976] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Mounting Native API routes" path=/api
machine # [    7.917691] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Creating Image cache" maxSize="100 MB" path=cache/images
machine # [    7.918787] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Finished initializing cache" cache=Image elapsedTime=1.4ms maxSize=100MB
machine # [    7.920279] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Starting scheduler"
machine # [    7.921054] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Periodic backup is DISABLED"
machine # [    7.921715] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Insight Collector is DISABLED"
machine # [    7.922350] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Scheduling DB optimizer" schedule="@every 24h"
machine # [    7.925970] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Starting plugin manager"
machine # [    7.927368] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Starting plugin manager" folder=/nix/store/lacwlwrn5za9qcaz2n3w7r8qii7q6d57-navidrome-0.63.2/share/plugins
machine # [    7.934833] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Started watcher for library" libraryID=1 name="Music Library" path=/mnt/music
machine # [    7.936271] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Watcher started for library" absoluteLibPath=/mnt/music libraryID=1 name="Music Library" path=/mnt/music
machine # [    7.937864] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Mounting Subsonic API routes" path=/rest
machine # [    7.938794] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Mounting Public Endpoints routes" path=/share
machine # [    7.939525] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Mounting LastFM Auth routes" path=/api/lastfm
machine # [    7.940295] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Mounting ListenBrainz Auth routes" path=/api/listenbrainz
machine # [    7.941236] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Mounting Background images routes" path=/backgrounds
machine # [    7.942061] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Mounting WebUI routes" path=/app
machine # [    7.945328] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Creating Transcoding cache" maxSize="100 MB" path=cache/transcoding
machine # [    7.946231] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Finished initializing cache" cache=Transcoding elapsedTime="177.676µs" maxSize=100MB
machine # [    7.964994] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Creating backgrounds cache" maxSize="100 MB" path=cache/backgrounds
machine # [    7.971892] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Finished initializing cache" cache=backgrounds elapsedTime=7.2ms maxSize=100MB
machine # [    7.975316] navidrome[683]: time="2026-07-27T02:07:04Z" level=warning msg="Could not get background images from image service" error="cache error: loader returned Get \"https://www.navidrome.org/images/index.yml\": dial tcp: lookup www.navidrome.org on [::1]:53: read udp [::1]:41069->[::1]:53: read: connection refused"
machine # [    7.984481] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="Discovered new plugin" plugin=listenbrainz-daily-playlist
machine # [    7.994851] navidrome[683]: time="2026-07-27T02:07:04Z" level=info msg="----> Navidrome server is ready!" address="127.0.0.1:4533" startupTime=611.8ms tlsEnabled=false
machine # Connection to localhost (127.0.0.1) 4533 port [tcp/*] succeeded!
```
Could you backup and then delete any existing state and start with a clean instance? I'm wondering if something is wrong in your database.
