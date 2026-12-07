From: "mkoppmann" <mkoppmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Mon, 07 Dec 2026 21:27:23 +0000
Message-ID: <471466.c7496663860@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-7496663860
X-GitHub-Login: mkoppmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gixy-Next 0.13.0 started flagging `keepalive_timeout` when it is set to 0. This is currently the case for Nextcloud’s notify_push: https://github.com/NixOS/nixpkgs/blob/86b8f7ff15cbd2c2456e823686ee6dfd2379c0a9/nixos/modules/services/web-apps/nextcloud-notify_push.nix#L177

Not sure if this check also affects other modules.

```
Problem: [low_keepalive_requests] keepalive_requests is below 1000, or keep-alive is disabled.
Description: The keepalive_requests directive should be at least 1000, and keepalive_timeout should not be 0. Lower values may result in client disconnections.
Additional info: https://gixy.io/plugins/low_keepalive_requests/
Reason: `keepalive_timeout 0` disables keep-alive: the connection is closed after every request (HTTP/1.x only: HTTP/2 and HTTP/3 use the server-level value).
Pseudo config:

server {
     server_name localhost;

     location ^~ /push/ {
             keepalive_timeout 0;
     }
}
```
