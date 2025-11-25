From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/anubis: default values for BIND and METRICS_BIND fail the module's own assertions
Date: Tue, 25 Nov 2025 10:44:32 +0000
Message-ID: <464783.c3574989739@nixpkgs.nixlore.dev>
In-Reply-To: <464783@nixpkgs.nixlore.dev>
References: <464783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464783#issuecomment-3574989739
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a bug imo, really annoying in your case but unfortunately a necessary change.

Since https://github.com/NixOS/nixpkgs/pull/437667, the module asserts when the configuration declares more than 1 anubis instance using unix sockets with their path under the same prefix (which is happening when relying on the defaults).  

The default values were not changed at the same time to avoid silently breaking setups upon `nixos-rebuild`. Imagine users relying on the default `METRICS_BIND` but they specified `/run/anubis/metrics.sock` in Prometheus: when upgrading to `25.11`, it would have resulted in a discrepancy between the default value and the configuration of the metrics aggregator.
Instead, we decided to migrate default values later, i.e. after users hit the asserts or the warnings and fix their configuration.

In your case you have multiple anubis instances listening on TCP and since you don't care about metrics you left the default config and it triggers the assert. Is that right?

This is annoying especially if you don't use metrics, but you can still see it has having an invalid configuration. Note that it's not possible to disable the metrics server. If I remember correctly, the anubis metrics server listens on `:9000` by default, except on NixOS where it uses unix sockets.

This should be fixed by https://github.com/NixOS/nixpkgs/pull/457055, which is a draft until the release of 25.11.
