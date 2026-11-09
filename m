From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 09 Nov 2026 11:41:39 +0000
Message-ID: <569784.c6739182051@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6739182051
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given how many dependencies there are, the blast radius of these updates is quite large.

- 0.43.1 now requires an OpenTelemetry update
- The OpenTelemetry update pulls in a Logfire reverse-dependency update, since currently packaged Logfire pins an upper OTEL API
- Updating Logfire somehow breaks Garth
- Garth upstream stopped development since Garmin changed its SSO, so this probably needs cleanup from nixpkgs
- That in turn needs an update of reverse dependencies of Garth
- Maybe other changes :(
