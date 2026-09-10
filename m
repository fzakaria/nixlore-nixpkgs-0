From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Thu, 10 Sep 2026 02:45:40 +0000
Message-ID: <524225.c5611876866@nixpkgs.nixlore.dev>
In-Reply-To: <524225@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#issuecomment-5611876866
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a flag to disable this setting directly? https://private-user-images.githubusercontent.com/76160668/636306593-d7fa726d-8264-4bd6-a758-440ffde55d60.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3ODkwMDAyNDUsIm5iZiI6MTc4ODk5OTk0NSwicGF0aCI6Ii83NjE2MDY2OC82MzYzMDY1OTMtZDdmYTcyNmQtODI2NC00YmQ2LWE3NTgtNDQwZmZkZTU1ZDYwLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjA5MTAlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYwOTEwVDAwMjU0NVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTc2MzdkZDVmYzA3MWU3NWNlNDg1YjhjZWI4MTFiNjE2NWEzNzMyYzQyNzg3N2E4NDRhZDg5ZWViNzA1ZjIzM2UmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JnJlc3BvbnNlLWNvbnRlbnQtdHlwZT1pbWFnZSUyRnBuZyJ9.n0CesUCXI19KZWzCuKnSDA33iNa7hqCVZgTaBCVOXfE

No flag or env var exists; the default is hardcoded in the app's settings service. It does not matter here though: on NixOS electron-updater selects its AppImage backend and disables itself when APPIMAGE is unset. The app logs APPIMAGE env is not defined, current application is not an AppImage and never checks, downloads or nags. So the toggle is a no-op under Nix and no patching is needed.

Here is what is being printed to stdout when running without APPIMAGE env:
```
22:30:12.147 › [AutoUpdater] Starting auto update checks
22:30:12.147 › APPIMAGE env is not defined, current application is not an AppImage
```
> If so, it would need to be enabled Otherwise, do you have the power at Google to add it yourself

I can see if I can do anything to remove it from the UI since it is a no-op anyway.

> for to make it so someone adds it? _Optionally, convincing your hierarchy to open source it lol but well_

I wish I could haha
