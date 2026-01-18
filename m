From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 18 Jan 2026 14:58:16 +0000
Message-ID: <479368.c3765380483@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3765380483
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if this is also happening for you guys, but on my own flake it seems that the launcher has stopped caring about the version of launcher that is provided by Nix, and is updating itself independently somehow.
> https://private-user-images.githubusercontent.com/97967776/537293739-eedaf5e8-49d9-4c0b-ad10-132317e81723.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3Njg3NDgyMDYsIm5iZiI6MTc2ODc0NzkwNiwicGF0aCI6Ii85Nzk2Nzc3Ni81MzcyOTM3MzktZWVkYWY1ZTgtNDlkOS00YzBiLWFkMTAtMTMyMzE3ZTgxNzIzLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjAxMTglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYwMTE4VDE0NTE0NlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWNmN2I4Y2NkZjNmMTFhZTI4YjlmZWZmYjFiZTczNDU0NmM4YmQ0ZmY4MWVhMDQ1ZTAzOTA5NmVjM2U4ZTdhODMmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.77UKFrvPbf7--R5wVNn0zp4bCwzU2MUIhi-6d4rBd7E
>
> Here I'm checking the version of the derivation I'm running, versus the version the launcher itself is specifying. I think they may have changed how it auto updates, so constant hash checking and updating may not be necessary anymore.
>
> It should be said that my derivation is based on the flatpak download, not sure if the same thing is happening for the zip version.

About 2 days ago I noticed that version displayed in the launcher and the version we get from the API (thus what version of the zip file we download) are different. I think the version displayed in the launcher is the game version and the nix package's version is the launcher version.

Reverting the latest version bump fails again as it wants to update the launcher, the GUI doesn't open:
```console
time=2026-01-18T15:56:54.143+01:00 level=INFO msg="error performing self-update: remove /nix/store/6q42bx3y3apza1323z4af891x93v8n52-hytale-launcher-unwrapped-2026.01.15-cbc56c3/opt/hytale-launcher/hytale-launcher: read-only file system"
```
