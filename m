From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver-manager_6: include `watchdog`
Date: Mon, 09 Mar 2026 23:13:33 +0000
Message-ID: <498379.c4027525173@nixpkgs.nixlore.dev>
In-Reply-To: <498379@nixpkgs.nixlore.dev>
References: <498379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498379#issuecomment-4027525173
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so re-reading the docs:

> By default, if you have python-watchdog installed on your system, the certificate files are automatically reloaded on change. When you update the certificate files, e.g. using ACME, the manager is notified of the changes and commands all workers to reload their certificate files.
>
> If you don’t have python-watchdog installed, this feature is not available and you will have to restart the knot-resolver service manually.
>
> You can also manually enable (true) and disable (false) this feature in the config, but if it is enabled and python-watchdog is not installed, the resolver will fail to start with a configuration validation error.

So setting `network.tls.watchdog=true` requires this library to be present, but by default just adding it results in the behaviour change (if you specify tls certs).

This probably makes sense? `extraFeatures` already pulls in the `http` module.
