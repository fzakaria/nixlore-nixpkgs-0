From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Mon, 02 Feb 2026 20:54:53 +0000
Message-ID: <461327.c3837410812@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3837410812
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My vote is to have a beszel-agent system user / group and a dbus rule.

I think the other solutions are flawed:
* The dbus daemon runs as the `messagebus` group. Adding `beszel-agent` to that group would grant unnecessary read access to dbus-related files.
* [`DynamicUser` does not need to be disabled if the actual user exists](https://unix.stackexchange.com/a/700238), and keeping it enabled adds some additional restrictions
* Setting the dbus implementation as the broker was suggested as a workaround for `DynamicUser = true`, but this has backwards compatibility problems as mentioned by @whitestrake.

Whereas adding a dbus rule does not require adding any extra binds or read paths in the beszel-agent service, and it seems to follow the principle of least privilege the most.
