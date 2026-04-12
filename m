From: "NooNameR" <NooNameR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: serverConfig never updates when qBittorrent.conf exists.
Date: Sun, 12 Apr 2026 20:44:08 +0000
Message-ID: <503103.c4232711001@nixpkgs.nixlore.dev>
In-Reply-To: <503103@nixpkgs.nixlore.dev>
References: <503103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503103#issuecomment-4232711001
X-GitHub-Login: NooNameR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually no, so that's config just before qbit started (pre-start) (which matches nixos)
```
[root@hommy:/var/lib]# cat /persist/var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf
[Application]
MemoryWorkingSetLimit=4096

[AutoRun]
enabled=true
program=/nix/store/a8fq3w2kisci7qz8wxxavski8jn3yk9n-qbittorrent-on-complete \"%I\" \"%T\" \"%R\" \"%F\" \"%L\" \"%G\"

[BitTorrent]
Session\AddTorrentStopped=false
Session\AlternativeGlobalDLSpeedLimit=20000
Session\AlternativeGlobalUPSpeedLimit=15000
Session\BTProtocol=1
Session\BandwidthSchedulerEnabled=true
Session\DHTEnabled=true
Session\DefaultSavePath=/mnt/user/data/torrents
Session\DisableAutoTMMByDefault=false
Session\DisableAutoTMMTriggers\CategoryChanged=false
Session\DisableAutoTMMTriggers\CategorySavePathChanged=false
Session\DisableAutoTMMTriggers\DefaultSavePathChanged=false
Session\Encryption=0
Session\FinishedTorrentExportDirectory=/var/lib/qBittorrent//data/.torrents
Session\GlobalDLSpeedLimit=0
Session\GlobalUPSpeedLimit=0
Session\IgnoreSlowTorrentsForQueueing=true
Session\LSDEnabled=true
Session\MaxActiveCheckingTorrents=1
Session\MaxActiveDownloads=1
Session\MaxActiveTorrents=-1
Session\MaxActiveUploads=-1
Session\PeXEnabled=true
Session\Preallocation=true
Session\QueueingSystemEnabled=true
Session\ShareLimitAction=Stop
Session\SlowTorrentsDownloadRate=500
Session\SlowTorrentsInactivityTimer=900
Session\SlowTorrentsUploadRate=100
Session\TorrentContentLayout=Original
Session\UseAlternativeGlobalSpeedLimit=true

[Network]
PortForwardingEnabled=false
Proxy\HostnameLookupEnabled=false
Proxy\Profiles\BitTorrent=true
Proxy\Profiles\Misc=true
Proxy\Profiles\RSS=true

[Preferences]
Connection\UPnP=false
General\DeleteTorrentsFilesAsDefault=true
General\StatusbarExternalIPDisplayed=true
Scheduler\days=EveryDay
WebUI\LocalHostAuth=false
WebUI\Password_PBKDF2=@ByteArray(knmaVE0sORdKnITlQxSit4iUdv3BUPx5xIXaYzGIUu8=:m3BBcmymEMMRiaJeEoQNXXPGZulI2w8ukLlfV73uQRb9KsRkStNb9rAXkILtL9FqJtwvO5eS0PxwG9VA55d4gg==)
```

that's immediately after start:
```
[root@hommy:/var/lib]# cat /persist/var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf
[BitTorrent]
Session\Port=50005
Session\QueueingSystemEnabled=false
Session\SSL\Port=61362

[LegalNotice]
Accepted=true

[Meta]
MigrationVersion=8

[Preferences]
WebUI\Port=18080
```

so something is overriding it...
