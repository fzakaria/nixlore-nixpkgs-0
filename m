From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: package does not expose port 8971 for reverse proxy
Date: Sat, 18 Jul 2026 15:04:00 +0000
Message-ID: <457976.c5011734411@nixpkgs.nixlore.dev>
In-Reply-To: <457976@nixpkgs.nixlore.dev>
References: <457976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457976#issuecomment-5011734411
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We expose the webui for authenticated users behind nginx on port 443. Is that insufficient?

8971 is the port that the upstream Docker container exposes to the reverse proxy. I think that is `127.0.0.1:5001` for us.

```nix
      upstreams = {
        frigate-api.servers = {
          "127.0.0.1:5001" = { };
        };
        frigate-mqtt-ws.servers = {
          "127.0.0.1:5002" = { };
        };
        frigate-jsmpeg.servers = {
          "127.0.0.1:8082" = { };
        };
        frigate-go2rtc.servers = {
          "127.0.0.1:1984" = { };
        };
      };
```
