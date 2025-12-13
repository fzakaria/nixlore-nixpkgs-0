From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/anubis: default values for BIND and METRICS_BIND fail the module's own assertions
Date: Sat, 13 Dec 2025 16:10:57 +0000
Message-ID: <464783.c3649575651@nixpkgs.nixlore.dev>
In-Reply-To: <464783@nixpkgs.nixlore.dev>
References: <464783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464783#issuecomment-3649575651
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed we were too optimistic with this change. Sorry for that. At least it prevents your system to have an incorrect configuration.
Please set `METRICS_BIND=/run/anubis/anubis-<instance name>/anubis-metrics.sock` for now (or `METRICS_BIND=/run/anubis/anubis/anubis-metrics.sock` if instance name is the empty string).

If you're willing to help, feel free to review https://github.com/NixOS/nixpkgs/pull/457055 and help back-porting the change. It fixes the default values which is what you would have expected with you're use case.
