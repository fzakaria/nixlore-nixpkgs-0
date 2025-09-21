From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rutorrent: rutorrent rpc freezes
Date: Sun, 21 Sep 2025 13:12:55 +0000
Message-ID: <444923.c3315988352@nixpkgs.nixlore.dev>
In-Reply-To: <444923@nixpkgs.nixlore.dev>
References: <444923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444923#issuecomment-3315988352
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rtorrent is causing this issue not rutorrent. But due to the way it represents (things no longer being able to communicate with the rpc sock) one may assume its rutorrent thats broken but thats not the case. As I take it rtorrent starts to behave weird (in regards to reacting to rpc calls) when it runs out of either sockets or file descriptors. This usually happens if you have a lot of torrents open.

The settings that regulate how many of these files can remain open are found at:

https://github.com/NixOS/nixpkgs/blob/9d8c0d262306c08ec4b0def2f33fdd1e3f8b095d/nixos/modules/services/torrent/rtorrent.nix#L152-L157

but note that the ulimit for your service/user/process may need to be changed as well (e.g via `systemd.services.rtorrent.serviceConfig.LimitNOFILE`). I've prepared a small fix that replaces the module you could apply it or come up with a more elegant solution ofc 

```nix
{
  modules = [
    "${nixpkgsRtorrentFilehandleFix}/nixos/modules/services/torrent/rtorrent.nix"
    {
      systemd.services.rtorrent.serviceConfig.LimitNOFILE = 10240;
      disabledModules = [ "services/torrent/rtorrent.nix" ];
    }
  ];
}
```

and `nixpkgsRtorrentFilehandleFix` you can obtain via  adding
```nix
inputs.nixpkgsRtorrentFilehandleFix.url = "github:bolives-hax/nixpkgs/rtorrent-filehandle-issue444923";
```

to your flake inputs. All it does is bump up the limits https://github.com/NixOS/nixpkgs/compare/master...bolives-hax:nixpkgs:rtorrent-filehandle-issue444923
