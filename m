From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pihole-web: Unable to start service with only port 80
Date: Wed, 05 Nov 2025 14:30:40 +0000
Message-ID: <458475.c3491538051@nixpkgs.nixlore.dev>
In-Reply-To: <458475@nixpkgs.nixlore.dev>
References: <458475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458475#issuecomment-3491538051
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the noise, no bug, a configuration issue.
I set the option `[dns.domain] name = "example.com"` and was not aware that the pihole then answers `<piholehostname>.example.com` with his own ip (not the ip from the reverse proxy), even when you added a local dns entry for that dns name.
I set it now to an empty string and it is working (pihole also set this to `lan` but that is an issue upstream). The toml file is fine.

About the build errors: That must be something temporary, now it builds fine with port set to `80`. I don't change anything, strange but not a bug I think.
