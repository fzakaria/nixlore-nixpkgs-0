From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Wed, 09 Sep 2026 21:28:20 +0000
Message-ID: <560589.c5608996033@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5608996033
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't download any GGUF model in Images -> Create -> Select image model
>
> https://private-user-images.githubusercontent.com/72203260/648542367-50c9b654-c472-4a2b-b881-68d3add38c22.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3ODg5ODA0NzUsIm5iZiI6MTc4ODk4MDE3NSwicGF0aCI6Ii83MjIwMzI2MC82NDg1NDIzNjctNTBjOWI2NTQtYzQ3Mi00YTJiLWI4ODEtNjhkM2FkZDM4YzIyLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjA5MDklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYwOTA5VDE4NTYxNVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTU3NjRiMGQxODQ4NWQ0NDczNWY5YWEyODI2NjhhNzFkZjNlYzc3OTJjNGUwZDZkY2YyOWI1YWIwMzZiODI2M2ImWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JnJlc3BvbnNlLWNvbnRlbnQtdHlwZT1pbWFnZSUyRnBuZyJ9.HkxiA6TBicRYYxqC-WASXVvDH_BTpRHMq6uwSwmV9Wg
> And in Model Hub -> Discover, I get :
>
> https://private-user-images.githubusercontent.com/72203260/648541863-8fca0dd7-08e5-42b9-b3f1-8b857af30995.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3ODg5ODA0NzUsIm5iZiI6MTc4ODk4MDE3NSwicGF0aCI6Ii83MjIwMzI2MC82NDg1NDE4NjMtOGZjYTBkZDctMDhlNS00MmI5LWIzZjEtOGI4NTdhZjMwOTk1LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjA5MDklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYwOTA5VDE4NTYxNVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWFlM2QxYWRhOTcyNjllMTA1Njg4ZWMzMmJkNjIxMjUwOGU2NWFhMjA1NDUyZWY2MzZhMDdkMDI2MDNiODVmMDcmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JnJlc3BvbnNlLWNvbnRlbnQtdHlwZT1pbWFnZSUyRnBuZyJ9.CBVtIl2UNj0A4sXk8Q4UhBpREI8MNuX2LuFjs8-x_UU
> I've tried the AppImage version, and both issues are gone. I get the issues on both the currently packaged unsloth-desktop and this PR's.

Thanks, the venv looks fine as you suggested. Looking back at the images you initially provided, i was wondering if you happen to have any particular vpn/proxy/dns-filtering active, even something lightweight (tailscale, pi-hole, desktop proxy settings)? And if you could please run the build with a reduced set of env vars with something like `env -i HOME=$HOME USER=$USER DISPLAY=$DISPLAY XAUTHORITY=$XAUTHORITY XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR DBUS_SESSION_BUS_ADDRESS=$DBUS_SESSION_BUS_ADDRESS unsloth-desktop` ( if you use X11) as I'm finding it hard to reproduce these errors and would like to rule out any session/shell environment carry-overs.
