From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: allow socket db connection
Date: Fri, 20 Feb 2026 22:18:40 +0000
Message-ID: <492411.c3937423263@nixpkgs.nixlore.dev>
In-Reply-To: <492411@nixpkgs.nixlore.dev>
References: <492411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492411#issuecomment-3937423263
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While a great idea on first though, it does have some issues.
1. It makes the module dependent on the config format of blocky (minor gripe)
2. Some Will actually want to use a db using tcp. Assuming that a user wants to use sockets isn't a solution.

Maybe we should just make this a bool flag...
Currently the simplest way to solve this issue would be to add this to your personal config:

`systemd.services.blocky.serviceConfig.RestrictAddressFamilies = [ "AF_UNIX" ];`

Need a second opinion.
