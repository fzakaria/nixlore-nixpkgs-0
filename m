From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 14 Jan 2026 15:28:45 +0000
Message-ID: <479368.c3750100490@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3750100490
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly, I'm not sure if disabling the auto updater adds any value.

Huh? We want it disabled because if there's a new update, the game just doesn't launch at all.

Failing startup logs
```
time=2026-01-14T20:57:07.347+05:30 level=INFO msg="starting hytale-launcher" version=2026.01.13-b6c7e88 branch=release
time=2026-01-14T20:57:07.374+05:30 level=INFO msg="setting current profile to 87db39d1-b490-446c-9e9f-b4b6bc7fc9ad"
time=2026-01-14T20:57:07.374+05:30 level=INFO msg="restoring previously selected channel" channel=release
time=2026-01-14T20:57:07.374+05:30 level=INFO msg="setting channel" channel=release current=<nil>
time=2026-01-14T20:57:07.374+05:30 level=INFO msg="app initialized"
time=2026-01-14T20:57:07.847+05:30 level=INFO msg="setting network mode" mode=online
time=2026-01-14T20:57:08.597+05:30 level=INFO msg="applying update" package=launcher
time=2026-01-14T20:57:09.395+05:30 level=INFO msg="starting hytale-launcher" version=2026.01.14-563c3d7 branch=release
time=2026-01-14T20:57:09.396+05:30 level=INFO msg="spawning update helper process" bin=/home/getpsyched/.local/share/Hytale/install/release/package/launcher/2026.01.14-563c3d7/hytale-launcher args="[-start-pid 637898 -source-exe /home/getpsyched/.local/share/Hytale/install/release/package/launcher/2026.01.14-563c3d7/hytale-launcher -dest-exe /nix/store/fdvgps3lgzpn56rwl7xlzay3kfp7njgp-hytale-launcher-unwrapped-2026.01.13-b6c7e88/opt/hytale-launcher/hytale-launcher -launcher-patchline release -launcher-version 2026.01.14-563c3d7]"
time=2026-01-14T20:57:09.446+05:30 level=INFO msg="starting hytale-launcher" version=2026.01.14-563c3d7 branch=release
time=2026-01-14T20:57:09.446+05:30 level=INFO msg="performing update" source=/home/getpsyched/.local/share/Hytale/install/release/package/launcher/2026.01.14-563c3d7/hytale-launcher target=/nix/store/fdvgps3lgzpn56rwl7xlzay3kfp7njgp-hytale-launcher-unwrapped-2026.01.13-b6c7e88/opt/hytale-launcher/hytale-launcher
time=2026-01-14T20:57:09.446+05:30 level=INFO msg="waiting for parent process to exit" pid=637898
time=2026-01-14T20:57:09.446+05:30 level=INFO msg="updating binary" from=/home/getpsyched/.local/share/Hytale/install/release/package/launcher/2026.01.14-563c3d7/hytale-launcher to=/nix/store/fdvgps3lgzpn56rwl7xlzay3kfp7njgp-hytale-launcher-unwrapped-2026.01.13-b6c7e88/opt/hytale-launcher/hytale-launcher
time=2026-01-14T20:57:09.446+05:30 level=ERROR msg="failed to remove existing executable" error="remove /nix/store/fdvgps3lgzpn56rwl7xlzay3kfp7njgp-hytale-launcher-unwrapped-2026.01.13-b6c7e88/opt/hytale-launcher/hytale-launcher: read-only file system"
time=2026-01-14T20:57:09.446+05:30 level=INFO msg="found game install" install="{Channel:release Package:game Version:2026.01.13-dcad8778f InstallDir:/home/getpsyched/.local/share/Hytale/install/release/package/game/latest CanValidateFiles:true}"
time=2026-01-14T20:57:09.447+05:30 level=ERROR msg="failed to update" error="remove /nix/store/fdvgps3lgzpn56rwl7xlzay3kfp7njgp-hytale-launcher-unwrapped-2026.01.13-b6c7e88/opt/hytale-launcher/hytale-launcher: read-only file system"
time=2026-01-14T20:57:09.447+05:30 level=INFO msg="found game install" install="{Channel:release Package:game Version:2026.01.13-dcad8778f InstallDir:/home/getpsyched/.local/share/Hytale/install/release/package/game/latest CanValidateFiles:true}"
time=2026-01-14T20:57:09.447+05:30 level=INFO msg="error performing self-update: remove /nix/store/fdvgps3lgzpn56rwl7xlzay3kfp7njgp-hytale-launcher-unwrapped-2026.01.13-b6c7e88/opt/hytale-launcher/hytale-launcher: read-only file system"
```
Of course, alternatively, I'd be fine if the launcher simply gives me a notification of a new update and doesn't outright crash trying to update itself. Which is also no-auto-updates in a way.
