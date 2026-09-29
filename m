From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Tue, 29 Sep 2026 21:11:54 +0000
Message-ID: <471466.c5898987273@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-5898987273
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nginx tests are now stuck on the `default_server` and  default `worker_processes` recommendation. Wondering what paths we want to go here.

```
>> Problem: [default_server_flag] Multiple servers share listen socket without default_server.
Description: No server marked as default_server for listen [::]:80. Add 'default_server' to one server block listening on this socket.
Additional info: https://gixy.io/plugins/default_server_flag/
Pseudo config:

server {
	server_name 0.my.test;
	
	listen [::0]:80;
}

server {
	server_name localhost;
	
	listen [::0]:80;
}

------------------------------------------------

>> Problem: [missing_worker_processes] Unset worker_processes defaults to single worker process.
Description: If worker_processes is unset, NGINX defaults to 1. In most cases, setting worker_processes to auto (one worker per CPU core) is recommended.
Additional info: https://gixy.io/plugins/missing_worker_processes/
Reason: Missing `worker_processes`. NGINX will only use one process (one CPU) by default.
Pseudo config:

# worker_processes 1;

==================== Summary ===================
Total issues:
    Informational: 0
    Low: 0
    Medium: 3
    High: 0
```
