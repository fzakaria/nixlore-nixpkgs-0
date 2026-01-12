From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: change onedrive-launcher target to network-online
Date: Mon, 12 Jan 2026 08:02:31 +0000
Message-ID: <478557.c3737305812@nixpkgs.nixlore.dev>
In-Reply-To: <478557@nixpkgs.nixlore.dev>
References: <478557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478557#issuecomment-3737305812
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`network-online.target` is a system target, not a user target:
```sh
$ systemctl status --user network-online.target
Unit network-online.target could not be found.

$ systemctl status network-online.target       
● network-online.target - Network is Online
```

So effectively, this change makes the service not start.
