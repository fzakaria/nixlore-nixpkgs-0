From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Develop a universal web service definition
Date: Sun, 03 Aug 2025 07:12:40 +0000
Message-ID: <22067.c3147849122@nixpkgs.nixlore.dev>
In-Reply-To: <22067@nixpkgs.nixlore.dev>
References: <22067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22067#issuecomment-3147849122
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll +1 this by mentioning Unix domain sockets. They help keep services out of the network namespace, which is easily made conflict, and having port numbers is redundant when you're running behind a reverse proxy.

I'm not sure how to permission Unix sockets correctly yet. Like user is service user and group is nginx? Vice versa? Systemd probably has a smart way to handle this with socket units; then we could also support socket activation.

If this issue isn't immediately actionable, one area to improve on would be to support unified port configuration in NixOS. I.e. check that service ports don't overlap.
