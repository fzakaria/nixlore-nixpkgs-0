From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: 4.3.11 -> 5.1.1
Date: Sat, 02 Aug 2025 01:39:12 +0000
Message-ID: <430154.c3146102700@nixpkgs.nixlore.dev>
In-Reply-To: <430154@nixpkgs.nixlore.dev>
References: <430154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430154#issuecomment-3146102700
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `exegol4` binary running the subcommand `info` is showing version 5.1.1, I'm not sure as to why exactly :
> https://private-user-images.githubusercontent.com/14914796/473558857-d6f661a4-cbb8-483f-8d1e-aac60e4f89ce.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTQwOTg1OTYsIm5iZiI6MTc1NDA5ODI5NiwicGF0aCI6Ii8xNDkxNDc5Ni80NzM1NTg4NTctZDZmNjYxYTQtY2JiOC00ODNmLThkMWUtYWFjNjBlNGY4OWNlLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA4MDIlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwODAyVDAxMzEzNlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPThjMzFlMjhkNjE5N2I4Yzk2MDQwMWM5YTIxYzM2OTZlZjhhNjM4Y2ZjMzJmMzA3OTg2ZDY2ZDQ1OTVmNGU0ZjImWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.5zQ8Sw5w-Qa26WFKJzQfw6jDGVfmHxhbBWS8s3H3eG8
>
> If you have some time to investigate why @Moraxyc
>
> The other `exegol` binary is all good as well, I'll approve once `exegol4` package shows up as `exegol` version `4.3.11`.

I was only able to reproduce this inside a `nixpkgs-review nix-shell`. I suspect it might be caused by conflicting environment variables, since both exegol4 and exegol executables share the same name (exegol). Building and using exegol4 directly does not seem to cause any issues.
```
➜ nom build .#exegol4
Finished at 09:38:45 after 1s

➜ ./result/bin/exegol info
[*] Exegol is currently in version v4.3.11
```
